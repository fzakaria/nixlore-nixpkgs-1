From: "thohlt" <thohlt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/archtika: init at 1.0.1
Date: Sat, 14 Dec 2024 22:07:02 +0000
Message-ID: <365218.rc1885403882@nixpkgs.nixlore.dev>
In-Reply-To: <365218.rc1885365569@nixpkgs.nixlore.dev>
References: <365218@nixpkgs.nixlore.dev> <365218.rc1885365569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365218#discussion_r1885403882
X-GitHub-Login: thohlt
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

Could you elaborate on this? Are you saying that instead of just including the full package derivation in the output, you would also include the api and web packages as individual units?
