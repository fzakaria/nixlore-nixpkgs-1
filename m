From: "Cloudef" <Cloudef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove broken symlinks in android-ndk-toolchain
Date: Sun, 16 Feb 2025 03:19:12 +0000
Message-ID: <382182.rc1957231850@nixpkgs.nixlore.dev>
In-Reply-To: <382182.rc1957194186@nixpkgs.nixlore.dev>
References: <382182@nixpkgs.nixlore.dev> <382182.rc1957194186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382182#discussion_r1957231850
X-GitHub-Login: Cloudef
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

llvm-as is for llvm bitcode, it's not actually native assembler
>llvm-as is the LLVM assembler. It reads a file containing human-readable LLVM assembly language, translates it to LLVM bitcode, and writes the result into a file or to standard output.

Using llvm-as as `as` most likely will not work as projects don't expect that.
