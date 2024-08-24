From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php81: libxml 2.13 compatibility
Date: Sat, 24 Aug 2024 10:07:29 +0000
Message-ID: <334411.rc1729906870@nixpkgs.nixlore.dev>
In-Reply-To: <334411.patch.fa088a9477b3@nixpkgs.nixlore.dev>
References: <334411@nixpkgs.nixlore.dev> <334411.patch.fa088a9477b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334411#discussion_r1729906870
X-GitHub-Login: jtojnar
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

What commit does this come from? **Edit:** Found it, https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664
