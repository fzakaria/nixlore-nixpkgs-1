From: "fundon" <fundon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: apple-source-releases/Libsystem on macOS
Date: Tue, 14 Nov 2023 18:51:25 +0000
Message-ID: <267510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267510
X-GitHub-Login: fundon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. `curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install`
2. `nix build .\#darwinConfigurations.r2d2.system --show-trace`

### Build log
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/wivpd84dpjghm0zfg2dj96wgjnxyb2ka-source.drv^*'

trying https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
^M100 2065k    0 2065k    0     0  1576k      0 --:--:--  0:00:01 --:--:-- 1576k^M100 9936k    0 9936k    0     0  4305k      0 --:--:--  0:00:02 --:--:-- 7878k^M100 12.5M    0 12.5M    0     0  4788k      0 --:--:--  0:00:02 --:--:-- 7836k
unpacking source archive /private/tmp/nix-build-source.drv-0/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz
mv: inter-device move failed: '/private/tmp/nix-build-source.drv-0/unpack/darling-d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b/src/opendirectory' to '/nix/store/a18g6gvfs8xbw33a9hq9nh3g3sl8r83p-source/src/opendirectory'; unable to remove target: Directory not empty
```
### Additional context

1. We can not set `NIX_INSTALLER_CASE_SENSITIVE=true` for  [nix-installer](https://github.com/DeterminateSystems/nix-installer), because it currently does not parse it.
2. `/nix`'s file system type is `apfs` and it is not `Case-sensitive`;
```
Volume Name:               Nix Store
Mounted:                   Yes
Mount Point:               /nix
File System Personality:   APFS
Type (Bundle):             apfs
Name (User Visible):       APFS
```
https://github.com/NixOS/nixpkgs/assets/27926/69cd1efd-51c3-48ed-8e0e-e078f229e754

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 23.1.0, macOS 14.1.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/Users/fundon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267510
