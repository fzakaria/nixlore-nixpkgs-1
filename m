From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chatterino7: init at 7.5.1
Date: Mon, 09 Dec 2024 22:24:56 +0000
Message-ID: <345298.rc1876848519@nixpkgs.nixlore.dev>
In-Reply-To: <345298.rc1876350136@nixpkgs.nixlore.dev>
References: <345298@nixpkgs.nixlore.dev> <345298.rc1876350136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345298#discussion_r1876848519
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33845,9 +33845,7 @@ with pkgs;
>      xwaylandSupport = false;
>    };
>  
> -  chatterino2 = callPackage ../applications/networking/instant-messengers/chatterino2 {
> -    stdenv = if stdenv.hostPlatform.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
> -  };
> +  inherit (callPackages ../applications/networking/instant-messengers/chatterino2 { } ) chatterino2 chatterino2-unstable chatterino7 chatterino7-unstable;

Hi, thanks for the input!

It is quite normal for people to choose the ["nightly builds"](https://github.com/Chatterino/chatterino2#nightly-build) if they experience any issues as it takes a while between versioned releases. Last release was at [April 24](https://github.com/Chatterino/chatterino2/releases/tag/v2.5.1). 
I followed the [nixpkgs versioning guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning)
