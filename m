From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Sun, 16 Jun 2024 20:09:18 +0000
Message-ID: <288691.rc1641970454@nixpkgs.nixlore.dev>
In-Reply-To: <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev> <288691.patch.29e9baf2fd0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#discussion_r1641970454
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/setup-hook.sh b/pkgs/tools/package-management/akku/setup-hook.sh
> @@ -0,0 +1,33 @@
> [...]
> +LOKO_LIBRARY_PATH
> +DIGAMMA_SITELIB
> +CHIBI_MODULE_PATH
> +GAUCHE_LOAD_PATH
> +'
> +
> +addToAkkuEnv () {
> +    adder="addToSearchPathWithCustomDelimiter"

Can you try to use just `addToSearchPath` ? It should be the same, as it defaults to the `:` separator.
