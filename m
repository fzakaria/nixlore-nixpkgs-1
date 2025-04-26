From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Sat, 26 Apr 2025 15:41:51 +0000
Message-ID: <401281.rc2061409777@nixpkgs.nixlore.dev>
In-Reply-To: <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.patch.ecc86b38f6da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2061409777
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -36,6 +36,8 @@ cargoSetupPostUnpackHook() {
>      @cargoConfig@
>  EOF
>  
> +    substituteInPlace .cargo/config.toml --subst-var-by BUILD_TOP "${NIX_BUILD_TOP:-/build}"

Should we not combine this with the `substitute` above?
