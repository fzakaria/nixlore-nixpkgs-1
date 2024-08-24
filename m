From: "piotrkwiecinski" <piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php81: replace local patch with an official commit
Date: Sat, 24 Aug 2024 12:50:23 +0000
Message-ID: <337001.rc1729957107@nixpkgs.nixlore.dev>
In-Reply-To: <337001.rc1729955756@nixpkgs.nixlore.dev>
References: <337001@nixpkgs.nixlore.dev> <337001.rc1729955756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337001#discussion_r1729957107
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/8.1.nix b/pkgs/development/interpreters/php/8.1.nix
> @@ -21,7 +21,10 @@ let
> [...]
> -      ./php81-fix-libxml2-2.13-compatibility.patch
> +      (fetchpatch {
> +        url = "https://github.com/php/php-src/commit/e2d97314ab342d434e778cd00a2f34e4bdb07664.patch";
> +        hash = "sha256-w0hyYUgbRGpvIBfWeDTSEUGpiJdyrtNjKy+Fn1vyAO0=";
> +      })
>        # Fix build with libxml2 2.13+. Has to be applied after libxml2 2.12 patch.
>        (fetchpatch {
>          url = "https://github.com/php/php-src/commit/9b4f6b09d58a4e54ee60443bf9a8b166852c03e0.patch";

It is a backport to PHP-8.2 branch. See this PR https://github.com/php/php-src/pull/14816
