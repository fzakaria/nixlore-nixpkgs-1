From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Wed, 21 May 2025 21:47:47 +0000
Message-ID: <406740.rc2101224718@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2101203879@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2101203879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2101224718
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/db/schema.nix b/pkgs/development/cuda-modules/db/schema.nix
> @@ -0,0 +1,413 @@
> [...]
> +              default = null;
> +              description = "Optional SPDX Identifier";
> +            };
> +            url = mkOption {
> +              type = nullOr str;
> +              default =
> +                let
> +                  ensureComposable = base: if lib.hasSuffix "/" base then base else "${base}/";

> leading slash

No-no, it's `hasSuffix`, so it just ensures there's a trailing slash
