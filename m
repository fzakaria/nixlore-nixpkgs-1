From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Wed, 17 Sep 2025 01:39:14 +0000
Message-ID: <401281.rc2354003405@nixpkgs.nixlore.dev>
In-Reply-To: <401281.rc2106176999@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.rc2106176999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2354003405
X-GitHub-Login: winterqt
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

70% sure this was just a cleanup. Let me split it and see whether I was right.
