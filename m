From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Thu, 24 Apr 2025 01:05:09 +0000
Message-ID: <401281.rc2057138853@nixpkgs.nixlore.dev>
In-Reply-To: <401281.rc2057136757@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.rc2057136757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2057138853
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -36,6 +36,13 @@ cargoSetupPostUnpackHook() {
> [...]
>  EOF
>  
> +    local buildTop="/build-top"
> +    if [ -n "$NIX_BUILD_TOP" ]; then
> +      buildTop="$NIX_BUILD_TOP"
> +    fi
> +
> +    substituteInPlace .cargo/config.toml --subst-var-by BUILD_TOP "$buildTop"

You can tell I don't use Bash frequently. Thanks!
