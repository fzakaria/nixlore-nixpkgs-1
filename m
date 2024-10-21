From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Mon, 21 Oct 2024 23:52:45 +0000
Message-ID: <342365.rc1809669007@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1809647052@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1809647052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809669007
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +
> +      runHook postInstall
> +    '';
> +  };
> +
> +  ocgcore = stdenv.mkDerivation rec {
> +    pname = "ygopro-core";
> +    version = deps.ocgcore-rev;

This is a git module so the context of versions doesn't really make sense here. Even if I update the script to fetch the commit and see if it has a related tag its not always going to resolve correctly.
