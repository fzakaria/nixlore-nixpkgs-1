From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.luasandbox: init at 4.1.2
Date: Sat, 19 Apr 2025 08:14:14 +0000
Message-ID: <399876.rc2051427927@nixpkgs.nixlore.dev>
In-Reply-To: <399876.patch.a0a5d1272d60@nixpkgs.nixlore.dev>
References: <399876@nixpkgs.nixlore.dev> <399876.patch.a0a5d1272d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399876#discussion_r2051427927
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/luasandbox/default.nix b/pkgs/development/php-packages/luasandbox/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    owner = "wikimedia";
> +    repo = "mediawiki-php-luasandbox";
> +    tag = version;
> +    hash = "sha256-HWObytoHBvxF9+QC62yJfi6MuHOOXFbSNkhuz5zWPCY=";
> +  };
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ lua51Packages.lua ];
> +  meta = with lib; {

Please get rid of `with lib;`, it makes evaluation run slower. Do it here and in the other PRs you submitted.

Thank you.
