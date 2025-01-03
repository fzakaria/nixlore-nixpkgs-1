From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Fri, 03 Jan 2025 21:41:40 +0000
Message-ID: <327052.rc1902188518@nixpkgs.nixlore.dev>
In-Reply-To: <327052.rc1901771007@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev> <327052.rc1901771007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#discussion_r1902188518
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1186,6 +1186,27 @@ self: super: {
> [...]
> +
> +    src = pkgs.fetchFromGitHub {
> +      owner = "IagoAbal";
> +      repo = "haskell-z3";
> +      # https://github.com/IagoAbal/haskell-z3/pull/88
> +      rev = "b77a17e5eeb7db82656bcbcd66c6e952207e69ca";
> +      hash = "sha256-spYijACiJFkIwLYV6NqQ7IJwNGtI/eaaIuWIIhNb6oY=";
> +    };

Incidentally, this solution is now more complicated than the original overrides to the z3_* boolean types, and we're also adding more dependencies on older z3 versions. I'm beginning to be more of a fan of the NIX_CFLAGS_COMPILE solution especially given that all the test suites pass and we can continue to track hackage.
