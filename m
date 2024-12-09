From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Chatterino7: init at 7.5.1
Date: Mon, 09 Dec 2024 16:58:06 +0000
Message-ID: <345298.rc1876350136@nixpkgs.nixlore.dev>
In-Reply-To: <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
References: <345298@nixpkgs.nixlore.dev> <345298.patch.27086b1617e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345298#discussion_r1876350136
X-GitHub-Login: SuperSandro2000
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

Why do we track unstable versions?
