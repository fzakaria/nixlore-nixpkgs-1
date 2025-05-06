From: "szcharlesji" <szcharlesji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghostty: does not bulid
Date: Tue, 06 May 2025 01:48:04 +0000
Message-ID: <404535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404535
X-GitHub-Login: szcharlesji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

ghostty cannot build. See the log.

### Steps to reproduce

add pkgs.ghostty

### Expected behaviour

build

### Screenshots

_No response_

### Relevant log output

```console
error: builder for '/nix/store/kki20r6xnyvjdrm95naciac566zgcypk-ghostty-1.1.3.drv' failed with exit code 1;
       last 25 log lines:
       > /private/tmp/nix-build-ghostty-1.1.3.drv-0/source/src/build/SharedDeps.zig:169:40: 0x1009cac73 in add (build)
       >         const libpng_dep = b.dependency("libpng", .{
       >                                        ^
       > /private/tmp/nix-build-ghostty-1.1.3.drv-0/source/src/build/GhosttyLib.zig:30:32: 0x1009e1843 in initStatic (build)
       >     var lib_list = try deps.add(lib);
       >                                ^
       > /private/tmp/nix-build-ghostty-1.1.3.drv-0/source/src/build/GhosttyXCFramework.zig:17:42: 0x1009e296b in init (build)
       >     const ios = try GhosttyLib.initStatic(b, &try deps.retarget(
       >                                          ^
       > /private/tmp/nix-build-ghostty-1.1.3.drv-0/source/build.zig:55:69: 0x1009e40c3 in build (build)
       >             const xcframework = try buildpkg.GhosttyXCFramework.init(b, &deps);
       >                                                                     ^
       > /nix/store/n0ci05xjhishsnf612v73xfacwgavrcj-zig-0.13.0/lib/zig/std/Build.zig:2117:43: 0x10099a757 in runBuild__anon_8410 (build)
       >         .ErrorUnion => try build_zig.build(b),
       >                                           ^
       > /nix/store/n0ci05xjhishsnf612v73xfacwgavrcj-zig-0.13.0/lib/zig/compiler/build_runner.zig:301:29: 0x1009956b7 in main (build)
       >         try builder.runBuild(root);
       >                             ^
       > /nix/store/n0ci05xjhishsnf612v73xfacwgavrcj-zig-0.13.0/lib/zig/std/start.zig:524:37: 0x10099cdc3 in main (build)
       >             const result = root.main() catch |err| {
       >                                     ^
       > ???:?:?: 0x198962b4b in ??? (???)
       > ???:?:?: 0x0 in ??? (???)
       > error: the following build command crashed:
       > /private/tmp/nix-build-ghostty-1.1.3.drv-0/source/.zig-cache/o/70d8936796c1216c79cff9a278ff0caf/build /nix/store/n0ci05xjhishsnf612v73xfacwgavrcj-zig-0.13.0/bin/zig /private/tmp/nix-build-ghostty-1.1.3.drv-0/source /private/tmp/nix-build-ghostty-1.1.3.drv-0/source/.zig-cache /private/tmp/nix-build-ghostty-1.1.3.drv-0/tmp.6QkzYAb7sB --seed 0xb1f107a -Z42272f9dcafc1640 -Dcpu=baseline -Doptimize=ReleaseFast --color off --system -Dversion-string=1.1.3 -Dapp-runtime=none -Dfont-backend=coretext -Dgtk-adwaita=true -Drenderer=metal -fsys=glslang --search-prefix /nix/store/akvlpshqncs3lni6j82xc4kzqzvz469m-glslang-15.1.0 --verbose
       For full logs, run:
         nix log /nix/store/kki20r6xnyvjdrm95naciac566zgcypk-ghostty-1.1.3.drv
error: 1 dependencies of derivation '/nix/store/qbd9d5m5wdhbd8rx8hpblwxfyhpgha64-activation-script.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qkqpjhnvfj87i8cq4mzshk07n3nbv2w2-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zkr0xfzzwj1yrzx9bwd5876p6pd1g32f-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9bng8szwmxmqizf0lw7jfs6psra5cwy3-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/781cg4fgi90a6n9jv7ql8ps7jzv8nchx-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ilm50ga8z5nf3xpy205fy5x7lkc7z961-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pf53rza7s5ggnfbkssdk0h2842z063k5-activation-chengji.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p99sgjm959wpy9zhvaxjkwpiv6qb32zd-darwin-system-25.05.760a11c.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/9239biv46qmqym6njxxzx9d8c957208x-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@jcollie @pluiedev @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/404535
