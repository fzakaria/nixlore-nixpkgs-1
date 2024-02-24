From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ncdu on Darwin
Date: Sat, 24 Feb 2024 02:47:42 +0000
Message-ID: <287861.c1962225863@nixpkgs.nixlore.dev>
In-Reply-To: <287861@nixpkgs.nixlore.dev>
References: <287861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287861#issuecomment-1962225863
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to bisect this, I realized that `zig` (more specifically, `zig_0_11`) itself was broken - the build was failing with `OSVersionDetectionFail` during stage 3. It turns out that Zig calls `std.zig.system.darwin.macos.detect` during the build, which [parses a couple of property list files in /System/Library/CoreServices to determine the OS version][1]. This was failing as I had `sandbox = relaxed` set in nix.conf. [Adding these files to `__impureHostDeps` resolved the `OSVersionDetectionFail` error][2], but Zig eventually hit the `DarwinSdkNotFound` error described in this PR. [Zig calls `/usr/bin/xcode-select` and `/usr/bin/xcrun`][3] to determine the macOS SDK version and path (this is impure as it's using SDK provided by Xcode). I tried to replace them with the binaries provided by `xcbuild` (which should use the SDK provided by Nix, IIUC), but [stage 3 was unable to link due to missing symbols][4].

Of course, disabling the Nix sandbox or setting `__noChroot` works, though this doesn't address the impurity (this also fixes the `ncdu` build):

```nix
final: prev: {
  ncdu = prev.ncdu.overrideAttrs {
    __noChroot = prev.ncdu.stdenv.isDarwin;
  };

  zig_0_11 = prev.zig_0_11.overrideAttrs {
    __noChroot = prev.zig_0_11.stdenv.isDarwin;
  };
}
```

[1]: https://github.com/ziglang/zig/blob/cfce81f7d5f11ab93b2d5fd26df41edf967f333b/lib/std/zig/system/darwin/macos.zig#L12
[2]: https://github.com/al3xtjames/nixpkgs/commit/42b775658dee9c7ea833afa47e546f67deac891f
[3]: https://github.com/ziglang/zig/blob/cfce81f7d5f11ab93b2d5fd26df41edf967f333b/lib/std/zig/system/darwin.zig
[4]: https://gist.github.com/al3xtjames/44e82fefd0d9aabceee4aeea10327c62
