From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove broken symlinks in android-ndk-toolchain
Date: Sun, 16 Feb 2025 13:32:01 +0000
Message-ID: <382182.rc1957327556@nixpkgs.nixlore.dev>
In-Reply-To: <382182.rc1957194186@nixpkgs.nixlore.dev>
References: <382182@nixpkgs.nixlore.dev> <382182.rc1957194186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382182#discussion_r1957327556
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
> @@ -133,10 +133,6 @@ rec {
>            ln -sf $tool $(echo $tool | sed 's/llvm-//')
>          done)
>  
> -      # handle last, as llvm-as is for llvm bytecode
> -      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/${targetPrefix}as
> -      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/as
> -

This?

```diff
-      # handle last, as llvm-as is for llvm bytecode
-      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/${targetPrefix}as
-      ln -sf $out/bin/${targetInfo.triple}-as $out/bin/as
+      ln -sf $out/bin/yasm $out/bin/${targetPrefix}as
+      ln -sf $out/bin/yasm $out/bin/as
```
