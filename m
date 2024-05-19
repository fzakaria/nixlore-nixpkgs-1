From: "eliandoran" <eliandoran@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] espanso: 2.1.8 -> 2.2-unstable-2024-05-14
Date: Sun, 19 May 2024 06:57:33 +0000
Message-ID: <311724.rc1605962138@nixpkgs.nixlore.dev>
In-Reply-To: <311724.patch.7ae67c6fa281@nixpkgs.nixlore.dev>
References: <311724@nixpkgs.nixlore.dev> <311724.patch.7ae67c6fa281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311724#discussion_r1605962138
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5135,7 +5135,8 @@ with pkgs;
>    eschalot = callPackage ../tools/security/eschalot { };
>  
>    espanso = callPackage ../applications/office/espanso {
> -    inherit (darwin.apple_sdk.frameworks) AppKit Cocoa Foundation IOKit Kernel AVFoundation Carbon QTKit AVKit WebKit;
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;

This can be simplified to just replacing `callPackage` with `darwin.apple_sdk_11.0.callPackage`

According to the documentation `doc/stdenv/platform-notes.chapter.md`:

> x86_64-darwin uses the 10.12 SDK by default, but some software is not compatible with that version of the SDK. In that case,
  the 11.0 SDK used by aarch64-darwin is available for use on x86_64-darwin. To use it, reference `apple_sdk_11_0` instead of
  `apple_sdk` in your derivation and use `pkgs.darwin.apple_sdk_11_0.callPackage` instead of `pkgs.callPackage`. On Linux, this will
  have the same effect as `pkgs.callPackage`, so you can use `pkgs.darwin.apple_sdk_11_0.callPackage` regardless of platform.

Nevertheless, this does not fix the build on darwin-x86_64. You seem to have quite a distinct problem. I have found a relatively similar issue here https://github.com/zed-industries/zed/issues/7036 , so it might be related to the clang version. Not sure why this happens on only a few packages, though, as I've upgraded a few packages to SDK11 with no issues.
