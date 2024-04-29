From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 29 Apr 2024 12:31:55 +0000
Message-ID: <289593.rc1583015504@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1579232024@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1579232024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1583015504
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/systemd-confinement.nix b/nixos/modules/security/systemd-confinement.nix
> @@ -98,8 +105,11 @@ in {
>          wantsAPIVFS = lib.mkDefault (config.confinement.mode == "full-apivfs");
>        in lib.mkIf config.confinement.enable {
>          serviceConfig = {
> -          RootDirectory = "/var/empty";
> -          TemporaryFileSystem = "/";

Oh, good catch! [I removed]((https://discourse.nixos.org/t/hardening-systemd-services/17147/14)) `TemporaryFileSystem = [ "/" ]` because [`ProtectSystem=` invalidates `TemporaryFileSystem=/`](https://github.com/systemd/systemd/issues/18999).
But then I did not notice that `/` was no longer necessarily owned by `root` but by the service's user, which is not a problem when `ProtectSystem=strict` (which is implied by `DynamicUser=true`), as `/` is then mounted read-only, but becomes a problem when only using `User=` (as it does not imply `ProtectSystem=strict`).

I can't explore solutions to that problem yet, but here are the details:

Using a `RuntimeDirectory=` as `RootDirectory=` has the side effect of using the service's user as the owner of `/`:
```console
$ sudo systemd-run -pUser=999 -P -pPrivateMounts=1 -pRuntimeDirectory=systemd-confinement/test -pRootDirectory=/run/systemd-confinement/test -pUMask=066 -pBindReadOnlyPaths=/nix/store -- $(realpath /bin/sh) -xc "PATH=$(dirname $(realpath -e $(which ls))); ls -ld /; mkdir -v /test"
Running as unit: run-u3733.service
+ PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin
+ ls -ld /
drwxr-xr-x 11 999 999 220 Apr 28 13:23 /
+ mkdir -v /test
mkdir: created directory '/test'
```

Whereas using `TemporaryFileSystem = [ "/" ]` has the side effect of making `root` the owner of `/`:
```console
$ sudo systemd-run -P -pUser=999 -pTemporaryFileSystem=/ -pPrivateMounts=1 -pRuntimeDirectory=systemd-confinement/test -pRootDirectory=/run/systemd-confinement/test -pUMask=066 -pBindReadOnlyPaths=/nix/store -- $(realpath /bin/sh) -xc "PATH=$(dirname $(realpath -e $(which ls))); ls -ld /; mkdir -v /test"
Running as unit: run-u3740.service
+ PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin
+ ls -ld /
drwxr-xr-x 7 0 0 140 Apr 28 13:28 /
+ mkdir -v /test
mkdir: cannot create directory '/test': Permission denied
```

The problem is not detected when using `DynamicUser=true` because it implies `ProtectSystem=strict`, making `/` read-only:
```console
$ sudo systemd-run -P -pUser=999 -pProtectSystem=strict -pPrivateMounts=1 -pRuntimeDirectory=systemd-confinement/test -pRootDirectory=/run/systemd-confinement/test -pUMask=066 -pBindReadOnlyPaths=/nix/store -- $(realpath /bin/sh) -xc "PATH=$(dirname $(realpath -e $(which ls))); ls -ld /; mkdir -v /test"
Running as unit: run-u3742.service
+ PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin
+ ls -ld /
drwxr-xr-x 11 999 999 220 Apr 28 13:29 /
+ mkdir -v /test
mkdir: cannot create directory '/test': Read-only file system
```
