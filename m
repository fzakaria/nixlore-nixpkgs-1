From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: libxml 2.13 compatibility
Date: Sat, 24 Aug 2024 12:15:38 +0000
Message-ID: <334411.rc1729950681@nixpkgs.nixlore.dev>
In-Reply-To: <334411.rc1729906870@nixpkgs.nixlore.dev>
References: <334411@nixpkgs.nixlore.dev> <334411.rc1729906870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334411#discussion_r1729950681
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
> @@ -5,12 +5,28 @@ let
> [...]
> +      (fetchpatch {
> +        url = "https://github.com/php/php-src/commit/061058a9b1bbd90d27d97d79aebcf2b5029767b0.patch";
> +        hash = "sha256-0hOlAG+pOYp/gUU0MUMZvzWpgr0ncJi5GB8IeNxxyEU=";
> +        excludes = [
> +          "NEWS"
> +        ];
> +      })
> +      # Backport of PHP_LIBXML_IGNORE_DEPRECATIONS_START and PHP_LIBXML_IGNORE_DEPRECATIONS_END

@jtojnar I'll PR actual commit patch instead of file. I'm just waiting for build to finish.
