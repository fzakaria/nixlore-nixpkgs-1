From: "software-artificer" <software-artificer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pipewire with bluezSupport=false
Date: Wed, 27 Dec 2023 10:16:14 +0000
Message-ID: <277076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277076
X-GitHub-Login: software-artificer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. set `bluezSupport` to `false` and try to build the `pipewire` package

### Build log
```
error: builder for '/nix/store/nvkxdnzcr6bf3gwydrp112w5sk6czqa3-pipewire-0.3.85.drv' failed with exit code 1;
       last 10 log lines:
       > Run-time dependency libavcodec found: YES 60.3.100
       > Run-time dependency libavformat found: YES 60.3.100
       > Run-time dependency libavutil found: YES 58.2.100
       > Did not find CMake 'cmake'
       > Found CMake: NO
       > Run-time dependency opus found: NO (tried pkgconfig)
       >
       > meson.build:303:11: ERROR: Dependency "opus" not found, tried pkgconfig
       >
       > A full log can be found at /build/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/nvkxdnzcr6bf3gwydrp112w5sk6czqa3-pipewire-0.3.85.drv'.
error: 1 dependencies of derivation '/nix/store/k5ml31v3wp9mdsc1f3mn2crsx4lxhmhs-SDL2-2.28.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xzin0rppjcapjw31x8ljqv3sdz80fs7k-gnome-shell-45.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i4n30yl81sg3yylrhr3vqdpldv0x9ypa-google-chrome-120.0.6099.109.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7ykmviy8km51fswx954h5sdxsaq7a751-hwdb.bin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zqzbbsfj8s3w70rmlk6yk80rxy6ywljl-openal-soft-1.23.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9j5p858g9qkyx77rjsx1r5sfv1g054jw-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0g6j0ima4giqwfyyslb0viickl46ivn0-nixos-system-heliodor-23.11.20231220.d65bcea.drv' failed to build
```
[Full log](https://github.com/filakhtov/test-proof-artifacts/blob/eba5e7cc8e58ec6187f64ef2673f47ec4cd5b2e1/gh/nixos/nixpkgs/277076/build.log)

### Additional context
I think we should add the `-Dopus=false` and `-Dbluez5-codec-opus=false` meson options when the `bluez` support is disabled to avoid the Opus dependency.

### Notify maintainers
ping @Kranzes @K900

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[garry@heliodor:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.20231220.d65bcea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277076
