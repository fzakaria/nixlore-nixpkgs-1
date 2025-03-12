From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: standardize JDKs on darwin
Date: Wed, 12 Mar 2025 16:18:13 +0000
Message-ID: <375212.rc1991852880@nixpkgs.nixlore.dev>
In-Reply-To: <375212.patch.fb14d786b378@nixpkgs.nixlore.dev>
References: <375212@nixpkgs.nixlore.dev> <375212.patch.fb14d786b378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375212#discussion_r1991852880
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix b/pkgs/development/compilers/temurin-bin/jdk-darwin-base.nix
> @@ -40,16 +40,19 @@ let
> [...]
>  
>        # Remove some broken manpages.
>        # Only for 11 and earlier.
> -      [ -e "$out/Contents/Home/man/ja" ] && rm -r $out/Contents/Home/man/ja
> +      [ -e "$bundle/Contents/Home/man/ja" ] && rm -r $bundle/Contents/Home/man/ja
>  
> -      ln -s $out/Contents/Home/* $out/
> +      ln -s $bundle/Contents/Home/* $out/

I can't see anything wrong with any of this. I just don't like it for "I don't like Darwin" reasons. Wacky paths.
