From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove broken symlinks in android-ndk-toolchain
Date: Sat, 15 Feb 2025 21:26:55 +0000
Message-ID: <382182.rc1957194186@nixpkgs.nixlore.dev>
In-Reply-To: <382182.patch.47304db205f2@nixpkgs.nixlore.dev>
References: <382182@nixpkgs.nixlore.dev> <382182.patch.47304db205f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382182#discussion_r1957194186
X-GitHub-Login: wolfgangwalther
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

It seems they were added for a specific reason. After this change, this will point to `llvm-as`, created from the part above - but there seemed to be an explicit intent to avoid that.

@Cloudef can you shine light on why you added this in #160554 and possibly also whether this is the right fix?
