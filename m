From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v8: 9.7.106.18 -> 12.5.227.9
Date: Sun, 26 May 2024 19:53:33 +0000
Message-ID: <314404.c2132378560@nixpkgs.nixlore.dev>
In-Reply-To: <314404@nixpkgs.nixlore.dev>
References: <314404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314404#issuecomment-2132378560
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 12 x86_64:
```
Command: python3 /private/tmp/nix-build-v8-12.5.227.9.drv-0/v8/build/mac/find_sdk.py --print_sdk_path --print_bin_path --print_sdk_build 10.12
Returned 1 and printed out:

/nix/store/ms4bhj33jn7sdrnai7zrq0bbhqfk3q92-xcodebuild-0.1.2-pre/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.0.sdk
/nix/store/ms4bhj33jn7sdrnai7zrq0bbhqfk3q92-xcodebuild-0.1.2-pre/Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/

stderr:

Traceback (most recent call last):
  File "/private/tmp/nix-build-v8-12.5.227.9.drv-0/v8/build/mac/find_sdk.py", line 112, in <module>
    sys.exit(main())
             ^^^^^^
  File "/private/tmp/nix-build-v8-12.5.227.9.drv-0/v8/build/mac/find_sdk.py", line 102, in main
    raise Exception('Failed to determine ProductBuildVersion' +
Exception: Failed to determine ProductBuildVersionfor SDK at path /nix/store/ms4bhj33jn7sdrnai7zrq0bbhqfk3q92-xcodebuild-0.1.2-pre/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.0.sdk/System/Library/CoreServices/SystemVersion.plist

See //build/toolchain/mac/BUILD.gn:5:1: whence it was imported.
import("//build/config/mac/mac_sdk.gni")
^--------------------------------------
See //build/config/BUILDCONFIG.gn:749:5: which caused the file to be included.
    action("${target_name}") {
    ^-------------------------
```
