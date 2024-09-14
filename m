From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qemu: fix static build
Date: Sat, 14 Sep 2024 17:19:18 +0000
Message-ID: <333923.rc1759769749@nixpkgs.nixlore.dev>
In-Reply-To: <333923.patch.70c3f375a2d3@nixpkgs.nixlore.dev>
References: <333923@nixpkgs.nixlore.dev> <333923.patch.70c3f375a2d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333923#discussion_r1759769749
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -110,11 +110,23 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # hostPlatform binaries during the configurePhase.
>      (with stdenv; buildPlatform.canExecute hostPlatform);
>  
> +  strictDeps = true;
> +
> +  nativeCheckInputs = [ pkg-config ];
> +  preCheck = ''
> +    # remove on next release: https://github.com/dgibson/dtc/commit/dcef5f834ea34bcb9f8d0e86db1268fde52ead77

Can we backport the patch instead?
