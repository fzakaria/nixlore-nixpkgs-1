From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armagetronad: fix desktop icon
Date: Sun, 28 Jan 2024 21:45:21 +0000
Message-ID: <284098.rc1468943936@nixpkgs.nixlore.dev>
In-Reply-To: <284098.patch.c6a79c0b353b@nixpkgs.nixlore.dev>
References: <284098@nixpkgs.nixlore.dev> <284098.patch.c6a79c0b353b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284098#discussion_r1468943936
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/armagetronad/default.nix b/pkgs/games/armagetronad/default.nix
> @@ -129,6 +129,12 @@ let
>        nativeBuildInputs = [ autoconf automake gnum4 pkg-config which python3 ]
>          ++ extraNativeBuildInputs;
>  
> +      postInstall = ''

Suggest: 

`lib.optionalString (!dedicatedServer) ''`
