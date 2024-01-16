From: "bcc32" <bcc32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plocate prints results twice with default configuration
Date: Tue, 16 Jan 2024 05:54:52 +0000
Message-ID: <281271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281271
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using more-or-less the default configuration for `services.locate` (with `package = pkgs.plocate`), the list of results is printed twice whenever running `locate`.

For example:

```
$ locate etc/shadow
/etc/shadow
/etc/shadow-
/etc/shadow
/etc/shadow-
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable the `locate` module like so:

```
  services.locate = {
    enable = true;
    package = pkgs.plocate;
    localuser = null;
    # prunePaths = options.services.locate.prunePaths.default ++ [ "/mnt/pool" ];
  };
```

2. Run the `update-locatedb` job
3. Run `locate PATTERN` with some file name that exists on the system

### Expected behavior
Matching files should each be printed once.

### Additional context
The issue is fixed if I unset the `LOCATE_PATH` environment variable.

plocate deliberately reads from **both** `LOCATE_PATH` and the hard coded default path, even if they are the same:

```cpp
	if (dbpaths.empty()) {
		// No -d given, so use our default. Note that this happens
		// even if LOCATE_PATH exists, to match mlocate behavior.
		dbpaths.push_back(DBFILE);
	}
```

The comment claims that this is also the behavior of mlocate, but I do not have an mlocate database installed and haven't wanted to change my running system to use mlocate.

It looks like `LOCATE_PATH` recently started being set in NixOS in #258575.

### Notify maintainers

@SuperSandro2000 @K900 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
aaron@nyc ~
❯ nix shell 'nixpkgs#nix-info' -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.69, NixOS, 23.11 (Tapir), 23.11.20240113.428544a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `""`
 - channels(aaron): `""`
 - nixpkgs: `not found`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281271
