From: "teekuningas" <teekuningas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_pipewire_1.2.7_=E2=86=92_1.3.83?=
Date: Fri, 28 Feb 2025 07:31:32 +0000
Message-ID: <385746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385746
X-GitHub-Login: teekuningas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

pipewire

### Upstream version

1.3.83

### Nixpkgs version

25.05.20250226.5135c59

### Changelog

_No response_

### Notify maintainers

Many new versions have come. I tried to overlay with:
```
  nixpkgs.overlays = [
    (self: super: {
      pipewire = super.pipewire.overrideAttrs (oldAttrs: rec {
        version = "1.3.83";
        src = super.fetchFromGitLab {
          domain = "gitlab.freedesktop.org";
          owner = "pipewire";
          repo = "pipewire";
          rev = version;
          sha256 = "sha256-atOvk7AMWZ7A9DnQQunVXlzGAVK3ITU85DkUfUsAJr4=";
        };
        buildInputs = oldAttrs.buildInputs ++ [ super.libebur128 ];
      });
    })
  ];
```
But I am getting:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/q57sw54lhazx5m71iqf5kcg1zqa0zszz-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/9z9srriz8i0fmhg2i7gq7pvrxbjcibch-icon-validator.patch
patching file src/validate-icon.c
Hunk #1 succeeded at 169 (offset 6 lines).
Hunk #2 succeeded at 189 (offset 6 lines).
Hunk #3 succeeded at 232 (offset 6 lines).
applying patch /nix/store/l15mv3xixg5pawbv576k9kwcw3mydd0r-installed-tests-path.patch
patching file meson.build
Hunk #1 succeeded at 39 (offset -1 lines).
patching file meson_options.txt
Hunk #1 succeeded at 42 (offset 4 lines).
applying patch /nix/store/4i1yysm0x2hd8bqx769n2ygx34g7hlpn-nix-pkgdatadir-env.patch
patching file src/portal-impl.c
applying patch /nix/store/7ib6j36ia10b6wb6fqaz3cs7csfsj31h-trash-test.patch
patching file tests/test_trash.py
applying patch /nix/store/nvvvcs2ab1rh32nsfvp3xq1nn2x3baxy-installed-tests-share.patch
patching file tests/share/applications/meson.build
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
mesonConfigurePhase flags: --prefix=/nix/store/7za3mlhxss2xla11sx0kgxrzcdvaci57-xdg-desktop-portal-1.18.4 --libdir=/nix/store/7za3mlhxss2xla11sx0kgxrzcdvaci57-xdg-desktop-portal-1.18.4/lib --libexecdir=/nix/stor>
The Meson build system
Version: 1.7.0
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: xdg-desktop-portal
Project version: 1.18.4
C compiler for the host machine: gcc (gcc 14.2.1 "gcc (GCC) 14.2.1 20241116")
C linker for the host machine: gcc ld.bfd 2.43.1
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/601zbsyxn1zqx22yrif9yxa1x450qfc8-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency flatpak found: YES 1.16.0
Compiler for C supports arguments -Wno-unused-parameter: YES 
Compiler for C supports arguments -Wno-sign-compare: YES 
Compiler for C supports arguments -Wno-missing-field-initializers: YES 
Checking for function "renameat2" : YES 
Has header "sys/vfs.h" : YES 
Has header "sys/mount.h" : YES 
Has header "sys/statfs.h" : YES 
Has header "sys/xattr.h" : YES 
Has header "sys/extattr.h" : NO 
Run-time dependency glib-2.0 found: YES 2.82.4
Run-time dependency gio-2.0 found: YES 2.82.4
Run-time dependency gio-unix-2.0 found: YES 2.82.4
Run-time dependency json-glib-1.0 found: YES 1.10.6
Run-time dependency fuse3 found: YES 3.16.2
Run-time dependency gdk-pixbuf-2.0 found: YES 2.42.12
...skipping...
FAILED: src/xdg-desktop-portal.p/pipewire.c.o 
gcc -Isrc/xdg-desktop-portal.p -Isrc -I../src -Idocument-portal -I../document-portal -I. -I.. -I/nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/include/glib-2.0 -I/nix/store/w1nz8qqc1l0dk6af9s36zchba>
../src/pipewire.c: In function 'pipewire_remote_new_sync':
../src/pipewire.c:332:35: error: passing argument 1 of 'pw_registry_add_listener' from incompatible pointer type [-Wincompatible-pointer-types]
  332 |   pw_registry_add_listener (remote->registry,
      |                             ~~~~~~^~~~~~~~~~
      |                                   |
      |                                   struct pw_proxy *
In file included from /nix/store/b5x1gdprz75aw41x1128sycawz7d3gk7-pipewire-1.3.83-dev/include/pipewire-0.3/pipewire/context.h:48,
                 from /nix/store/b5x1gdprz75aw41x1128sycawz7d3gk7-pipewire-1.3.83-dev/include/pipewire-0.3/pipewire/protocol.h:26,
                 from /nix/store/b5x1gdprz75aw41x1128sycawz7d3gk7-pipewire-1.3.83-dev/include/pipewire-0.3/pipewire/proxy.h:90,
                 from /nix/store/b5x1gdprz75aw41x1128sycawz7d3gk7-pipewire-1.3.83-dev/include/pipewire-0.3/pipewire/client.h:16,
                 from /nix/store/b5x1gdprz75aw41x1128sycawz7d3gk7-pipewire-1.3.83-dev/include/pipewire-0.3/pipewire/pipewire.h:15,
                 from ../src/pipewire.c:23:
/nix/store/b5x1gdprz75aw41x1128sycawz7d3gk7-pipewire-1.3.83-dev/include/pipewire-0.3/pipewire/core.h:564:71: note: expected 'struct pw_registry *' but argument is of type 'struct pw_proxy *'
  564 | PW_API_REGISTRY_IMPL int pw_registry_add_listener(struct pw_registry *registry,
      |                                                   ~~~~~~~~~~~~~~~~~~~~^~~~~~~~
[64/209] Compiling C object src/xdg-desktop-portal.p/permissions.c.o
[65/209] Compiling C object src/xdg-desktop-portal.p/realtime.c.o
[66/209] Compiling C object src/xdg-desktop-portal.p/portal-impl.c.o
[67/209] Compiling C object src/xdg-desktop-portal.p/power-profile-monitor.c.o
[68/209] Compiling C object src/xdg-desktop-portal.p/restore-token.c.o
[69/209] Compiling C object src/xdg-desktop-portal.p/open-uri.c.o
[70/209] Compiling C object src/xdg-desktop-portal.p/secret.c.o
[71/209] Compiling C object src/xdg-desktop-portal.p/trash.c.o
[72/209] Compiling C object src/xdg-desktop-portal.p/settings.c.o
[73/209] Compiling C object src/xdg-desktop-portal.p/sd-escape.c.o
[74/209] Compiling C object src/xdg-desktop-portal.p/xdg-desktop-portal.c.o
[75/209] Compiling C object src/xdg-desktop-portal.p/screenshot.c.o
[76/209] Compiling C object src/xdg-desktop-portal.p/session.c.o
[77/209] Compiling C object src/xdg-desktop-portal.p/request.c.o
[78/209] Compiling C object src/xdg-desktop-portal.p/remote-desktop.c.o
[79/209] Compiling C object src/xdg-desktop-portal.p/wallpaper.c.o
[80/209] Compiling C object src/xdg-desktop-portal.p/screen-cast.c.o
[81/209] Compiling C object src/xdg-desktop-portal.p/location.c.o
[82/209] Compiling C object src/xdg-desktop-portal.p/xdp-utils.c.o
In file included from /nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/include/glib-2.0/glib/gstring.h:37,
                 from /nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/include/glib-2.0/glib/giochannel.h:36,
                 from /nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/include/glib-2.0/glib.h:56,
                 from /nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/include/glib-2.0/gobject/gbinding.h:30,
                 from /nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/include/glib-2.0/glib-object.h:24,
                 from /nix/store/mi6jd4b1wg86y5a0irak3r2bid1az5gj-json-glib-1.10.6-dev/include/json-glib-1.0/json-glib/json-types.h:32,
                 from /nix/store/mi6jd4b1wg86y5a0irak3r2bid1az5gj-json-glib-1.10.6-dev/include/json-glib-1.0/json-glib/json-glib.h:29,
                 from ../src/xdp-utils.c:23:
../src/xdp-utils.c: In function 'xdp_app_info_remap_path':
/nix/store/18la66bfb39im9k4f97i1ksxlk8rwm09-glib-2.82.4-dev/include/glib-2.0/glib/gstrfuncs.h:170:38: warning: 'strlen' reading 1 or more bytes from a region of size 0 [-Wstringop-overread]
  170 |             const size_t __str_len = strlen (_G_STR_NONNULL (__str));         \
      |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/xdp-utils.c:520:16: note: in expansion of macro 'g_str_has_prefix'
  520 |       else if (g_str_has_prefix (path, "/run/host/usr/"))
      |                ^~~~~~~~~~~~~~~~
cc1: note: source object is likely at address zero
[83/209] Compiling C object src/xdg-desktop-portal.p/meson-generated_.._xdp-impl-dbus.c.o
[84/209] Compiling C object src/xdg-desktop-portal.p/meson-generated_.._xdp-dbus.c.o
ninja: build stopped: subcommand failed.
```

Are there plans to do the update before 1.4? @K900

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/385746
