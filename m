From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 22:10:20 +0000
Message-ID: <365218.rc1885404681@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1885365569@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1885365569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885404681
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/archtika/package.nix b/pkgs/by-name/ar/archtika/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  api = stdenv.mkDerivation {
> +    name = "api";
> +    src = "${src}/rest-api";
> +    installPhase = ''
> +      mkdir -p $out/rest-api/db/migrations
> +      cp -r db/migrations/* $out/rest-api/db/migrations
> +    '';
> +  };

Yes. The full `symlinkJoin`ed package could probably also be put in the module, with individual package options for the web part and the API part that get combined in a single derivation with the module.
