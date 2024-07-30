From: "jotapesse" <jotapesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: insync
Date: Tue, 30 Jul 2024 18:38:21 +0000
Message-ID: <331139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331139
X-GitHub-Login: jotapesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `$ sudo nixos-rebuild boot --upgrade`

Eventually nixos-rebuild fails and exits with the last few lines regarding the `insync-3.9.1.60010` package build fail:

### Build log

```
auto-patchelf: 3 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency liblzma.so.5 wanted by /nix/store/lh4ndfnqs18m4lxsfjdmrd2br57rmk5f-insync-pkg-3.9.1.60010/lib/insync/libsystemd.so.0
error: auto-patchelf could not satisfy dependency liblz4.so.1 wanted by /nix/store/lh4ndfnqs18m4lxsfjdmrd2br57rmk5f-insync-pkg-3.9.1.60010/lib/insync/libsystemd.so.0
error: auto-patchelf could not satisfy dependency libgcrypt.so.20 wanted by /nix/store/lh4ndfnqs18m4lxsfjdmrd2br57rmk5f-insync-pkg-3.9.1.60010/lib/insync/libsystemd.so.0
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: builder for '/nix/store/1ivs98gq956yvv37v3j7dijapsh7r279-insync-pkg-3.9.1.60010.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/bp89gkar93n8dxg0c40bfr38bnmq15rl-insync-3.9.1.60010.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ffshvjiynra5k466vgkfszzjvvsr4c0m-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g03xgmnr9h1h7rwalkh46mk5yvnpz94i-nixos-system-asus-pn50-24.11pre659698.52ec9ac3b123.drv' failed to build
```

### Notify maintainers
@hellwolf 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11pre652902.693bc46d169f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nix-snapd, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Could you please check it? Can this be related to the following [reported issue](https://forums.insynchq.com/t/insync-does-not-start-after-latest-update-3-9-1-60010-on-kde-neon-6-solved-via-new-version-3-9-2-60014/19968). By the way - the latest available `insync` version seems to be `3.9.3.60019` - could you please upgrade to it and possibly it will resolve it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331139
