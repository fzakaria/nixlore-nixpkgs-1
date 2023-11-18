From: "UmBsublime" <UmBsublime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: octoprint
Date: Sat, 18 Nov 2023 19:26:48 +0000
Message-ID: <268351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268351
X-GitHub-Login: UmBsublime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `octoprint`

### Build log
```
[root@nixpi:~]# nix-shell -p octoprint
these 2 derivations will be built:
  /nix/store/qy4fk0p7x3ikz4ybchjw6ahyi3pp523r-source.drv
  /nix/store/ifabqk77dx0sc3dr409hp6bp739g1hlq-python3.10-OctoPrint-1.9.3.drv
building '/nix/store/qy4fk0p7x3ikz4ybchjw6ahyi3pp523r-source.drv'...

trying https://github.com/OctoPrint/OctoPrint/archive/1.9.3.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 5765k    0 5765k    0     0  2898k      0 --:--:--  0:00:01 --:--:-- 4256k
unpacking source archive /build/1.9.3.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/qy4fk0p7x3ikz4ybchjw6ahyi3pp523r-source.drv':
         specified: sha256-SYN/BrcukHMDwk70XGu/pO45fSPr/KOEyd4wxtz2Fo0=
            got:    sha256-71uE8JvcS++xH8WSVWj5x0+9s3XIwf3A64c6YtxpSRc=
error: 1 dependencies of derivation '/nix/store/ifabqk77dx0sc3dr409hp6bp739g1hlq-python3.10-OctoPrint-1.9.3.drv' failed to build
```
### Additional context

This is done on a raspberry pi 4, I believe this patch here meant to fix an issue on darwin is related to my issue. The previous has was correct for me on rpi4.

https://github.com/NixOS/nixpkgs/commit/29441c4a472289150bc58f5ec3d8a8ed4046a725

Note: I am very new to nix/nixos so I might just be missing something trivial.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@nixpi:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.21, NixOS, 23.11 (Tapir), 23.11pre536534.ca012a02bf83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268351
