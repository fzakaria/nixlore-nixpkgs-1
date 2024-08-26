From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtz: 0.5.3 -> 0.7.0
Date: Mon, 26 Aug 2024 20:16:38 +0000
Message-ID: <337471.rc1731772018@nixpkgs.nixlore.dev>
In-Reply-To: <337471.patch.32ad55e98a2a@nixpkgs.nixlore.dev>
References: <337471@nixpkgs.nixlore.dev> <337471.patch.32ad55e98a2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337471#discussion_r1731772018
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rtz/default.nix b/pkgs/tools/misc/rtz/default.nix
> @@ -41,9 +47,16 @@ rustPlatform.buildRustPackage rec {
>  
>    buildFeatures = [ "web" ];
>  
> +  # ${swagger-ui} is read-only and the copy made by the build script
> +  # is as well. Remove it so that checks can copy it again.
> +  checkPhase = ''
> +    find target -name $(basename ${swagger-ui}) -delete

This would usually go in `preCheck`, so you don't have to repeat the default on the next line.
