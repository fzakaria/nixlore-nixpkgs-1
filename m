From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set pname, version and name correctly in buildFHSEnvBubblewrap
Date: Sat, 21 Oct 2023 12:00:38 +0000
Message-ID: <262506.rc1367718362@nixpkgs.nixlore.dev>
In-Reply-To: <262506.patch.5ab4b6890d56@nixpkgs.nixlore.dev>
References: <262506@nixpkgs.nixlore.dev> <262506.patch.5ab4b6890d56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262506#discussion_r1367718362
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/default.nix b/pkgs/build-support/build-fhsenv-bubblewrap/default.nix
> @@ -27,12 +27,15 @@
> [...]
>  assert (pname != null || version != null) -> (name == null && pname != null); # You must declare either a name or pname + version (preferred).
>  
>  with builtins;
>  let
> -  pname = if args ? name && args.name != null then args.name else args.pname;
> -  versionStr = lib.optionalString (version != null) ("-" + version);
> +  pname = if args ? pname && args.pname != null then args.pname else lib.getName args.name;
> +  versionStr = lib.optionalString (version != null || name != null) ("-" + (if version != null then version else (lib.getVersion name)));

The `version` attribute of the final derivation is still `null` when only `name` is passed.
<https://github.com/NixOS/nixpkgs/blob/8fc9bb20e48ad01bd837726f48e1575aedbee9a5/pkgs/build-support/build-fhsenv-bubblewrap/default.nix#L226>

For example:
```console
$ nix eval github:nixos/nixpkgs/pull/262506/head#legacyPackages.x86_64-linux.osu-lazer-bin.pname
"osu-lazer-bin"
$ nix eval github:nixos/nixpkgs/pull/262506/head#legacyPackages.x86_64-linux.osu-lazer-bin.version
null
```
I think it is a little inconsistent.

Maybe we should do something similar to `version`.
```nix
# lib.getVersion returns "" on failure
versionFromName = let v = lib.getVersion name; in if v == "" then null else v;
version = if args ? version && args.version != null then args.version else versionFromName;
versionStr = lib.optionalString (version != null) ("-" + version)
```
