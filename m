From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bold: init at 0.1.0
Date: Sun, 19 Jan 2025 15:40:58 +0000
Message-ID: <373289.c2600915826@nixpkgs.nixlore.dev>
In-Reply-To: <373289@nixpkgs.nixlore.dev>
References: <373289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373289#issuecomment-2600915826
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
log lines:
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > zig build flags: -Dcpu=baseline --release=safe --color off
       > thread 9794443 panic: no macOS SDK found
       > /private/tmp/nix-build-bold-0.1.0.drv-0/source/test/test.zig:18:87: 0x10461542b in addTests (build)
       >     opts.macos_sdk = std.zig.system.darwin.getSdk(b.allocator, builtin.target) orelse @panic("no macOS SDK found");
       >                                                                                       ^
       > /private/tmp/nix-build-bold-0.1.0.drv-0/source/build.zig:98:38: 0x1045d9e17 in build (build)
       >     test_step.dependOn(tests.addTests(b, exe, .{
       >                                      ^
       > /nix/store/cjga11fv11521652y515qv5kisvn889p-zig-0.13.0/lib/zig/std/Build.zig:2116:33: 0x1045be757 in runBuild__anon_8412 (build)
       >         .Void => build_zig.build(b),
       >                                 ^
       > /nix/store/cjga11fv11521652y515qv5kisvn889p-zig-0.13.0/lib/zig/compiler/build_runner.zig:301:29: 0x1045b96b7 in main (build)
       >         try builder.runBuild(root);
       >                             ^
       > /nix/store/cjga11fv11521652y515qv5kisvn889p-zig-0.13.0/lib/zig/std/start.zig:524:37: 0x1045c0d9b in main (build)
       >             const result = root.main() catch |err| {
       >                                     ^
       > ???:?:?: 0x187aa0273 in ??? (???)
       > ???:?:?: 0x0 in ??? (???)
       > error: the following build command crashed:
       > /private/tmp/nix-build-bold-0.1.0.drv-0/source/.zig-cache/o/c0bc9a606919549c09832a94a68872d6/build /nix/store/cjga11fv11521652y515qv5kisvn889p-zig-0.13.0/bin/zig /private/tmp/nix-build-bold-0.1.0.drv-0/source /private/tmp/nix-build-bold-0.1.0.drv-0/source/.zig-cache /private/tmp/nix-build-bold-0.1.0.drv-0/tmp.Mw7yO8ULme --seed 0x3cb41dd5 -Z086dcd204f351df0 -Dcpu=baseline --release=safe --color off
       For full logs, run 'nix log /nix/store/3fdxxqfl90p7c7dlki23r45sl3blx1jy-bold-0.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/8ry2qjkd80jmfaf8szab0cxn7wa5fpgh-review-shell.drv' failed to build
```
