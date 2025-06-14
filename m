From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.extensions.systemd: init at 0.1.2-unstable-2018-06-11
Date: Sat, 14 Jun 2025 17:35:24 +0000
Message-ID: <416733.rc2147035725@nixpkgs.nixlore.dev>
In-Reply-To: <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
References: <416733@nixpkgs.nixlore.dev> <416733.patch.7c701efdc221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416733#discussion_r2147035725
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/systemd/default.nix b/pkgs/development/php-packages/systemd/default.nix
> @@ -17,6 +18,13 @@ buildPecl {
>      hash = "sha256-UhpE9QXChqKLBqutpQ2Y6neo/ULlJGNojf9DCYJfQMU=";
>    };
>  
> +  patches = [
> +    (fetchurl {
> +      url = "https://github.com/systemd/php-systemd/pull/8.diff";
> +      hash = "sha256-g73qI6gKpj5keaGIXdujcii8IWSSBUK9h8gUUVNcKVc=";
> +    })

This should be `fetchpatch` and a comment explaining why this patch is required must be added.
