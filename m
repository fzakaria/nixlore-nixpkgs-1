From: "korfuri" <korfuri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosConfigurations with `environment.noXlibs` can't be built with `nixos-rebuild build-vm`
Date: Sun, 05 Nov 2023 15:44:24 +0000
Message-ID: <265675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265675
X-GitHub-Login: korfuri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm writing a new NixOS configuration for a headless machine. As such I have it configured with `environment.noXlibs = true;`, through the `minimal` profile. I can `nixos-rebuild build` the configuration fine, but `nixos-rebuild build-vm` or build-vm-with-bootloader fails with a build error in `gtk+` which can't find `cairo-xlib`.

### Steps To Reproduce
This minimal flake reproduces the problem for me:

```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { nixpkgs, ... }@attrs: {
    nixosConfigurations = {
      test = nixpkgs.lib.nixosSystem rec {
        system = "x86_64-linux";
        specialArgs = attrs // { inherit system; };
        modules = [{
          networking.hostName = "test";
          fileSystems."/" = {
            device = "none";
            fsType = "tmpfs";
          };
          environment.noXlibs = true;
          system.stateVersion = "23.11";
        }];
      };
    };
  };
}
```

My flake.lock is up to date, with nixpkgs pinned to 85f1ba3e51676fa8cc604a3d863d729026a6b8eb.

The build fails with:

```
$ nixos-rebuild --flake .#test build-vm
building the system configuration...
warning: Git tree '/tmp/test-nix-vm' is dirty
error: build of '/nix/store/i12b1xyj7qvy9fgxhsr21psgvdk6kgvz-gtk+3-3.24.38.drv' on 'ssh://nix-builder@indri' failed: builder for '/nix/store/i12b1xyj7qvy9fgxhsr21psgvdk6kgvz-gtk+3-3.24.38.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency xkbcommon found: YES 1.5.0
       > Run-time dependency iso-codes found: YES 4.15.0
       > Run-time dependency tracker-sparql-3.0 found: YES 3.5.3
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency cairo-xlib found: NO (tried pkgconfig)
       >
       > meson.build:506:9: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig
       >
       > A full log can be found at /build/gtk+-3.24.38/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/i12b1xyj7qvy9fgxhsr21psgvdk6kgvz-gtk+3-3.24.38.drv'.
error: builder for '/nix/store/i12b1xyj7qvy9fgxhsr21psgvdk6kgvz-gtk+3-3.24.38.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency xkbcommon found: YES 1.5.0
       > Run-time dependency iso-codes found: YES 4.15.0
       > Run-time dependency tracker-sparql-3.0 found: YES 3.5.3
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency cairo-xlib found: NO (tried pkgconfig)
       >
       > meson.build:506:9: ERROR: Dependency "cairo-xlib" not found, tried pkgconfig
       >
       > A full log can be found at /build/gtk+-3.24.38/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/i12b1xyj7qvy9fgxhsr21psgvdk6kgvz-gtk+3-3.24.38.drv'.
error: 1 dependencies of derivation '/nix/store/a3kb1yw57hpcmhwzyn6ymrbhmacwb4sr-qtbase-5.15.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3xkmcdyn84ixadbwivkzm15gffbnr8ag-qmake-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/g6ymgncl283rxka49kwki3xwgrx5p58v-qttranslations-5.15.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y923s3qa9rjk9212n3gp9f6kbzymwwls-qtbase-5.15.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f0kzin415lxh1ja9hqzw61z83pvkb5b3-python3.11-PyQt5-5.15.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ilfkkqc2l3sym73rfg0vxx9nck3b8a87-ffado-2.4.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jjqzhq5q2frjlp70s9jygy162q8l8rn2-pipewire-0.3.80.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6m1b9nwg4w1znxwschpf16lq0ywx5skc-qemu-host-cpu-only-8.1.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/imc0mkd7q3dxbhj215ygkp4md4ircs33-run-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hpyksyg27vvk39zzx4j28az194rvbdh8-unit-qemu-guest-agent.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nnm0l6lys7jvw39va50j320mwhr7kinp-nixos-vm.drv' failed to build
```

### Expected behavior
The build should succeed, and I should be able to launch a VM of the configuration. The VM should be built without X libs or other graphical dependencies.

### Screenshots
n/a, logs above

### Additional context
* It seems that the failure occurs when building host tooling (i.e. the launch script), but building this should not be affected by the noXlibs settings of the guest. I think it is reasonable to expect that the host has X libs, although I'm not certain of that.
* As the dependency goes through pipewire, I tried disabling pipewire in a number of ways, but that does not change anything.

### Notify maintainers

@RaitoBezarius 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[korfuri@kelyus:/tmp/test-nix-vm]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20230929.f5892dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(korfuri): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265675
