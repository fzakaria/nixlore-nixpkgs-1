From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fastfetch: switch to apple-sdk_15
Date: Sat, 02 Nov 2024 00:09:19 +0000
Message-ID: <352623.c2452740763@nixpkgs.nixlore.dev>
In-Reply-To: <352623@nixpkgs.nixlore.dev>
References: <352623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352623#issuecomment-2452740763
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
fastfetch> /tmp/nix-build-fastfetch-2.28.0.drv-0/source/src/detection/gpu/gpu_apple.m:59:40: warning: 'MTLGPUFamilyMetal3' is only available on macOS 13.0 or newer [-Wunguarded-availability-new]
fastfetch>             if ([device supportsFamily:MTLGPUFamilyMetal3])
fastfetch>                                        ^~~~~~~~~~~~~~~~~~
fastfetch> /nix/store/p3hq1kd6lw5zwqznwzsh4gy72mmhriwp-apple-sdk-15.0/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLDevice.h:222:5: note: 'MTLGPUFamilyMetal3' has been marked as being introduced in macOS 13.0 here, but the deployment target is macOS 11.0.0
fastfetch>     MTLGPUFamilyMetal3 API_AVAILABLE(macos(13.0), ios(16.0)) = 5001,
fastfetch>     ^
fastfetch> /tmp/nix-build-fastfetch-2.28.0.drv-0/source/src/detection/gpu/gpu_apple.m:59:40: note: enclose 'MTLGPUFamilyMetal3' in an @available check to silence this warning
fastfetch>             if ([device supportsFamily:MTLGPUFamilyMetal3])
fastfetch>                                        ^~~~~~~~~~~~~~~~~~
fastfetch> 1 warning generated.
```
Just double checking this real quick.

Gonna just create a patch to add an available check and upstream it.
