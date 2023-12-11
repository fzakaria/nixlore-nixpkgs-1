From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wamr: fix darwin build
Date: Mon, 11 Dec 2023 13:30:04 +0000
Message-ID: <273421.rc1422469632@nixpkgs.nixlore.dev>
In-Reply-To: <273421.rc1422294322@nixpkgs.nixlore.dev>
References: <273421@nixpkgs.nixlore.dev> <273421.rc1422294322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273421#discussion_r1422469632
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -41394,7 +41394,9 @@ with pkgs;
>  
>    wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
>  
> -  wamr = callPackage ../development/interpreters/wamr { };
> +  wamr = callPackage ../development/interpreters/wamr {
> +    stdenv = if stdenv.isDarwin then darwin.apple_sdk_11_0.stdenv else stdenv;
> +  };

Nice, thank you. Updated.
