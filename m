From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Sun, 25 May 2025 11:51:35 +0000
Message-ID: <401281.rc2106176999@nixpkgs.nixlore.dev>
In-Reply-To: <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2106176999
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -27,15 +27,12 @@ cargoSetupPostUnpackHook() {
> [...]
> -
> -    cat >> .cargo/config.toml <<'EOF'
> +    cat $config - >> .cargo/config.toml <<'EOF'
>      @cargoConfig@
>  EOF
> 
> +    substituteInPlace .cargo/config.toml --subst-var-by vendor "$cargoDepsCopy" --subst-var-by BUILD_TOP "${NIX_BUILD_TOP:-/build}"
> +

Not immediately clear to me why this is moving around — could it be explained in the commit message, or maybe broken out into its own commit if that makes sense?
