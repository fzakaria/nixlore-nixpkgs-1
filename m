From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] haskellPackages.csound-expression-dynamic: unbreak
Date: Wed, 06 Dec 2023 16:52:22 +0000
Message-ID: <270705.rc1417660485@nixpkgs.nixlore.dev>
In-Reply-To: <270705.rc1413081184@nixpkgs.nixlore.dev>
References: <270705@nixpkgs.nixlore.dev> <270705.rc1413081184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270705#discussion_r1417660485
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -918,6 +918,24 @@ self: super: {
> [...]
> +      src = (pkgs.fetchFromGitHub {
> +        owner = "spell-music";
> +        repo = "csound-expression";
> +        rev = "345df2c91c9831dd895f58951990165598504814";
> +        hash = "sha256-6qPiKsZwZpqB2kmckKDKyQPTcWPIaVwi+EYs74tRod0=";
> +      }) + "/csound-expression-dynamic";
> +      editedCabalFile = null;
> +      broken = false;

Yeah, I suspected something like that.
