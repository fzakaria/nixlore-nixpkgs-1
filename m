From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucap: fix overriding with overrideAttrs
Date: Tue, 17 Jun 2025 15:11:56 +0000
Message-ID: <417562.rc2152532747@nixpkgs.nixlore.dev>
In-Reply-To: <417562.rc2152495770@nixpkgs.nixlore.dev>
References: <417562@nixpkgs.nixlore.dev> <417562.rc2152495770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417562#discussion_r2152532747
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnucap/package.nix b/pkgs/by-name/gn/gnucap/package.nix
> @@ -53,42 +35,59 @@ stdenv.mkDerivation {
> [...]
> -    };
> -}
> +        installPhase = ''
> +          mkdir -p $out/bin
> +          cp ${wrapper} $out/bin/gnucap
> +        '';
> +
> +        inherit (finalAttrs) meta;

Ah good point yes, I should've done that. Will keep in mind for the next PRs, I have a feeling this will be one similar error after the next :D

(will leave the general comments for @raboof to potentially address)
