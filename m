From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Sat, 12 Jul 2025 20:14:04 +0000
Message-ID: <388463.c3066016707@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-3066016707
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok I might have something here: Pigeonhole calls Dovecot's `mkdir_parents` in `sieve_storage_setup_bin_path()`, its function signature looks like this:
```c
int sieve_storage_setup_bin_path(struct sieve_storage *storage, mode_t mode)
```
this function is only called in 1 file, `sieve-script.c`, specifically in 2 places in that file:
```c
int sieve_script_binary_save_default(struct sieve_script *script ATTR_UNUSED,
				     struct sieve_binary *sbin,
				     const char *path, bool update,
				     mode_t save_mode)
{
	struct sieve_storage *storage = script->storage;
	enum sieve_error error_code;
	int ret;

	if (path == NULL) {
		e_debug(script->event, "No path to save Sieve script");
		sieve_script_set_error(
			script, SIEVE_ERROR_NOT_POSSIBLE,
			"Cannot save script binary for this storage");
		return -1;
	}

// here
	if (storage->bin_path != NULL &&
	    str_begins_with(path, storage->bin_path) &&
	    sieve_storage_setup_bin_path(
		script->storage, mkdir_get_executable_mode(save_mode)) < 0)
		return -1;

	e_debug(script->event, "Saving binary to '%s'", path);

	ret = sieve_binary_save(sbin, path, update, save_mode, &error_code);
	if (ret < 0) {
		sieve_script_set_error(script, error_code,
				       "Failed to save script binary");
		return -1;
	}
	return 0;
}

// [...]

const char *sieve_script_binary_get_prefix(struct sieve_script *script)
{
	struct sieve_storage *storage = script->storage;

// and here
	if (storage->bin_path != NULL &&
	    sieve_storage_setup_bin_path(storage, 0700) >= 0)
		return t_strconcat(storage->bin_path, "/", script->name, NULL);
	if (script->v.binary_get_prefix == NULL)
		return NULL;

	return script->v.binary_get_prefix(script);
}
```
the latter uses `0700` as `mode`, but the former calls `mkdir_get_executable_mode(save_mode)`, effectively using the same mode as the sieve binary it is going to save (see `sieve_binary_save(sbin, path, update, save_mode, &error_code)` a few lines lower)

looking at my server, compiled sieve binaries get saved as read-only: `-r--r--r--` (see my previous comment), so if `sieve_script_binary_save_default` reuses that when calling `sieve_storage_setup_bin_path`, then the resulting directory will also be read-only

factor in the call to `mkdir_get_executable_mode()` in Dovecot's source - which adds the executable bit - and you get `0555` / `dr-xr-xr-x`:
```
mode_t mkdir_get_executable_mode(mode_t mode)
{
	/* add the execute bit if either read or write bit is set */
	if ((mode & 0600) != 0) mode |= 0100;
	if ((mode & 0060) != 0) mode |= 0010;
	if ((mode & 0006) != 0) mode |= 0001;
	return mode;
}
```
too tired to verify this now, but my guess is that the original `-r--r--r--` on compiled sieve binaries comes from the sieve script in the Nix store being read-only & Dovecot trying to copy / reuse those permissions for the resulting binary

***

just tested with the below patch (be wary of the tabs when copying / applying), unless anyone yells at me that this is stupid by tomorrow I'll open a PR on the pigeonhole repo to see what upstream has to say
```nix
      (dovecot_pigeonhole.overrideAttrs (_: {
        patches = [
          (pkgs.writeTextFile {
            name = "pigeonhole-dir-perm.patch";
            text = ''
              diff --git a/src/lib-sieve/sieve-script.c b/src/lib-sieve/sieve-script.c
              index 67526c4e..f7b1b8f7 100644
              --- a/src/lib-sieve/sieve-script.c
              +++ b/src/lib-sieve/sieve-script.c
              @@ -748,7 +748,7 @@ int sieve_script_binary_save_default(struct sieve_script *script ATTR_UNUSED,
               	if (storage->bin_path != NULL &&
               	    str_begins_with(path, storage->bin_path) &&
               	    sieve_storage_setup_bin_path(
              -		script->storage, mkdir_get_executable_mode(save_mode)) < 0)
              +		script->storage, 0700) < 0)
               		return -1;

               	e_debug(script->event, "Saving binary to '%s'", path);
            '';
```
