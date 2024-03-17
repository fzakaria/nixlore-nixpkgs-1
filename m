From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2023.20240114 -> 2023-final
Date: Sun, 17 Mar 2024 19:43:07 +0000
Message-ID: <296453.rc1527600671@nixpkgs.nixlore.dev>
In-Reply-To: <296453.rc1527289751@nixpkgs.nixlore.dev>
References: <296453@nixpkgs.nixlore.dev> <296453.rc1527289751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296453#discussion_r1527600671
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3315,7 +3315,12 @@ with pkgs;
>  
>    astc-encoder = callPackage ../tools/graphics/astc-encoder { };
>  
> -  asymptote = libsForQt5.callPackage ../tools/graphics/asymptote { };
> +  asymptote = libsForQt5.callPackage ../tools/graphics/asymptote {
> +    stdenv = if stdenv.isDarwin
> +      # SDK >= 10.13 required for open_memstream

Somehow the linker ignores `libmemstream.a`. I tried the manual `LDFLAGS` to see `-L/.../memstream-0.1/lib -lmemstream` on the command line, but it didn't make a difference. I am not sure what is going on here.
