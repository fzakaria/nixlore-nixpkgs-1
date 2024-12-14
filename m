From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 19:31:57 +0000
Message-ID: <365218.rc1885365569@nixpkgs.nixlore.dev>
In-Reply-To: <365218.patch.f05962d7fc11@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.patch.f05962d7fc11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885365569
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

It's best to split these in separate packages. (Even if their sources are the same monorepo)
