From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] z3: 4.8.17 -> 4.13.4; z3_4_12: 4.12.5 -> 4.12.6
Date: Fri, 03 Jan 2025 13:08:44 +0000
Message-ID: <327052.rc1901771007@nixpkgs.nixlore.dev>
In-Reply-To: <327052.patch.3af07aa4d35d@nixpkgs.nixlore.dev>
References: <327052@nixpkgs.nixlore.dev> <327052.patch.3af07aa4d35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327052#discussion_r1901771007
X-GitHub-Login: sternenseemann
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

Is it possible *just* to apply the patch. The build would then fail when upstream makes a new release and we'd automatically know we can remove this override.
