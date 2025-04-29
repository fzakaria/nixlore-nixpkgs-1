From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustPlatform.cargoSetupHook: remove references to build directory in binaries
Date: Tue, 29 Apr 2025 01:33:40 +0000
Message-ID: <401281.rc2065196022@nixpkgs.nixlore.dev>
In-Reply-To: <401281.rc2061409777@nixpkgs.nixlore.dev>
References: <401281@nixpkgs.nixlore.dev> <401281.rc2061409777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401281#discussion_r2065196022
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -36,6 +36,8 @@ cargoSetupPostUnpackHook() {
>      @cargoConfig@
>  EOF
>  
> +    substituteInPlace .cargo/config.toml --subst-var-by BUILD_TOP "${NIX_BUILD_TOP:-/build}"

It's not quite that simple. The new flag is going in the `target.${rustcTarget}.rustflags` setting, which is specified in the `cargoConfig` value. That's not part of the contents being substituted by the `substitute` above.

The way to do this would be to rewrite the previous substitution entirely so it looks something like
```bash
    config="$cargoDepsCopy/.cargo/config.toml"
    if [[ ! -e $config ]]; then
      config=@defaultConfig@
    fi

    cat $config - >> .cargo/config.toml <<'EOF'
    @cargoConfig@
EOF

    substituteInPlace .cargo/config.toml \
      --subst-var-by vendor "$cargoDepsCopy" \
      --subst-var-by BUILD_TOP "${NIX_BUILD_TOP:-/build}"
```
