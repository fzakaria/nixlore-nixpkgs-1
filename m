From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl: patch netrc parsing bug for password-only entries
Date: Fri, 24 Jan 2025 13:31:30 +0000
Message-ID: <376126.c2612539057@nixpkgs.nixlore.dev>
In-Reply-To: <376126@nixpkgs.nixlore.dev>
References: <376126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376126#issuecomment-2612539057
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin builds are broken because the apple_sdk fails to build on staging:

```
Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-apple-sdk-11.3.drv-0/ in /nix/store/glqpxlqsp68ldks0mcpc81ypizw9fbqf-apple-sdk-11.3...
       > ERROR: noBrokenSymlinks: the symlink /nix/store/glqpxlqsp68ldks0mcpc81ypizw9fbqf-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/PrivateFrameworks/CoreSymbolication.framework/Versions/A/A is reflexive /nix/store/glqpxlqsp68ldks0mcpc81ypizw9fbqf-apple-sdk-11.3/Platforms/MacOSX.platform/Developer/SDKs/MacOSX11.3.sdk/System/Library/PrivateFrameworks/CoreSymbolication.framework/Versions/A/A
       > ERROR: noBrokenSymlinks: found 0 dangling symlinks and 1 reflexive symlinks
       For full logs, run 'nix log /nix/store/8jvjnrv2zsf9sf6crdxf4sxqxlr91qbx-apple-sdk-11.3.drv'.
```

PR: https://github.com/NixOS/nixpkgs/pull/376043
