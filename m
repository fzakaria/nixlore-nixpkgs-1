From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/release.nix: enable pkgsLLVM
Date: Sun, 22 Dec 2024 16:34:27 +0000
Message-ID: <330567.rc1894988566@nixpkgs.nixlore.dev>
In-Reply-To: <330567.rc1894981867@nixpkgs.nixlore.dev>
References: <330567@nixpkgs.nixlore.dev> <330567.rc1894981867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330567#discussion_r1894988566
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-attrpaths-parallel.nix b/pkgs/top-level/release-attrpaths-parallel.nix
> @@ -18,7 +19,12 @@ let
> [...]
>      inherit path;
> -    inherit checkMeta includeBroken systems;
> +    inherit
> +      checkMeta
> +      includeBroken
> +      includeSubpackages
> +      systems
> +      ;

Yes but I still think it isn't a bad idea to have this so if someone runs this in their own setup, they could disable it.
