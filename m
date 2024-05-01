From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Wed, 01 May 2024 20:32:51 +0000
Message-ID: <289593.rc1586794215@nixpkgs.nixlore.dev>
In-Reply-To: <289593.rc1579232024@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev> <289593.rc1579232024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#discussion_r1586794215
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

@aszlig, alas, though `TemporaryFileSystem=/` is (currently) compatible to some extent with `ProtectSystem=strict` (implied by `DynamicUser=true`), it is however incompatible with both `ProtectSystem=full` or `ProtectSystem=true`:

```console
$ sudo systemd-run -P -pTemporaryFileSystem=/ -pProtectSystem=full -pPrivateMounts=1 -pRootDirectory=/run/systemd-confinement/test -pRuntimeDirectory=systemd-confinement/test -pUMask=066 -pBindReadOnlyPaths=/nix/store -- $(realpath -e /bin/sh) -xc "PATH=$(dirname $(realpath -e $(which ls))); ls -la /; mkdir -v /test"
Running as unit: run-u2785.service

$ systemctl status run-u2785.service
× run-u2785.service - /nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash -xc PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin; ls -la /; mkdir -v /test
     Loaded: loaded (/run/systemd/transient/run-u2785.service; transient)
  Transient: yes
     Active: failed (Result: exit-code) since Wed 2024-05-01 21:41:44 CEST; 18s ago
   Duration: 10ms
    Process: 195345 ExecStart=/nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash -xc PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin; ls -la /; mkdir -v /test (code=exited, status=226/NAMESPACE)
   Main PID: 195345 (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
        CPU: 6ms

mai 01 21:41:44 oignon systemd[1]: Started /nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash -xc PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin; ls -la /; mkdir -v /test.
mai 01 21:41:44 oignon (bash)[195345]: run-u2785.service: Failed to set up mount namespacing: /run/systemd-confinement/test/etc: No such file or directory
mai 01 21:41:44 oignon (bash)[195345]: run-u2785.service: Failed at step NAMESPACE spawning /nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash: No such file or directory
mai 01 21:41:44 oignon systemd[1]: run-u2785.service: Main process exited, code=exited, status=226/NAMESPACE
mai 01 21:41:44 oignon systemd[1]: run-u2785.service: Failed with result 'exit-code'.

$ sudo systemd-run -P -pTemporaryFileSystem=/ -pProtectSystem=true -pPrivateMounts=1 -pRootDirectory=/run/systemd-confinement/test -pRuntimeDirectory=systemd-confinement/test -pUMask=066 -pBindReadOnlyPaths=/nix/store -- $(realpath -e /bin/sh) -xc "PATH=$(dirname $(realpath -e $(which ls))); ls -la /; mkdir -v /test"
Running as unit: run-u2786.service

$ systemctl status run-u2786.service
× run-u2786.service - /nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash -xc PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin; ls -la /; mkdir -v /test
     Loaded: loaded (/run/systemd/transient/run-u2786.service; transient)
  Transient: yes
     Active: failed (Result: exit-code) since Wed 2024-05-01 21:41:51 CEST; 48min ago
   Duration: 12ms
    Process: 195363 ExecStart=/nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash -xc PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin; ls -la /; mkdir -v /test (code=exited, status=226/NAMESPACE)
   Main PID: 195363 (code=exited, status=226/NAMESPACE)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
        CPU: 10ms

mai 01 21:41:51 oignon systemd[1]: Started /nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash -xc PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin; ls -la /; mkdir -v /test.
mai 01 21:41:51 oignon (bash)[195363]: run-u2786.service: Failed to set up mount namespacing: /run/systemd-confinement/test/usr: No such file or directory
mai 01 21:41:51 oignon (bash)[195363]: run-u2786.service: Failed at step NAMESPACE spawning /nix/store/rnzr5gb65b4f5xk7dmljk93km9wpsll6-bash-interactive-5.2-p15/bin/bash: No such file or directory
mai 01 21:41:51 oignon systemd[1]: run-u2786.service: Main process exited, code=exited, status=226/NAMESPACE
mai 01 21:41:51 oignon systemd[1]: run-u2786.service: Failed with result 'exit-code'
```

The goal is to deny write access to `/` to non-root users,
- `TemporaryFileSystem=/` gives us that through the ownership of `/` by `root` (instead of the service's user inherited from `RuntimeDirectory=`).
- `ProtectSystem=strict` gives us that by mounting `/` read-only (while keeping its ownership to the service's user).

To avoid the incompatibilities of `TemporaryFileSystem=/` mentionned above, I suggest to mount `/` read-only in all cases with `ReadOnlyPaths = [ "+/" ]`:

```console
$ sudo systemd-run -P -pReadOnlyPaths=+/ -pUser=999 -pPrivateMounts=1 -pRootDirectory=/run/systemd-confinement/test -pRuntimeDirectory=systemd-confinement/test -pUMask=066 -pBindReadOnlyPaths=/nix/store -- $(realpath -e /bin/sh) -xc "PATH=$(dirname $(realpath -e $(which ls))); ls -la /; mkdir -v /test"
Running as unit: run-u2780.service
+ PATH=/nix/store/59mv7mybz16jjvnkz4z5shqgaqm4k009-coreutils-full-9.3/bin
+ ls -la /
total 0
drwxr-xr-x  11 999 999  220 May  1 19:40 .
drwxr-xr-x  11 999 999  220 May  1 19:40 ..
drwxr-xr-x  21   0   0 3800 May  1 16:52 dev
drwxr-xr-x   2   0   0   40 May  1 19:40 etc
drwxr-xr-x   3   0   0   60 May  1 19:40 nix
dr-xr-xr-x 321   0   0    0 May  1 19:40 proc
drwxr-x---   2   0   0   40 May  1 19:40 root
drwxrwxrwt   5   0   0  100 May  1 19:40 run
dr-xr-xr-x  13   0   0    0 Apr 29 18:38 sys
drwxr-xr-x   2   0   0   40 May  1 19:40 usr
drwxr-xr-x   2   0   0   40 May  1 19:40 var
+ mkdir -v /test
mkdir: cannot create directory '/test': Read-only file system
```
I *guess* this would require at least two changes to the current tests:
1. to no longer expect `root` to be able to write to some paths (like `/bin`) (at least not without first remounting `/` in read-write mode).
2. to no longer expect non-`root` users to fail to write to certain paths with a "permission denied" error code, but with a "read-only file system" error code.
