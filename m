From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ty: init at 0.0.1-alpha.5
Date: Thu, 08 May 2025 16:04:47 +0000
Message-ID: <405281.rc2080028565@nixpkgs.nixlore.dev>
In-Reply-To: <405281.patch.73c6a4b92a8a@nixpkgs.nixlore.dev>
References: <405281@nixpkgs.nixlore.dev> <405281.patch.73c6a4b92a8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405281#discussion_r2080028565
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +  #
> +  # `stdenv.hostPlatform.rust.cargoShortTarget` is taken from `cargoSetupHook`'s `installPhase`,
> +  # which constructs a path as below to reference the built binary.
> +  preCheck = ''
> +    export CARGO_BIN_EXE_ty="$PWD"/target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/ty
> +  '';
> +
> +  doCheck = true;

```suggestion
```

https://github.com/NixOS/nixpkgs/blob/80594614adcb1730d536fa2009524b679997f375/pkgs/build-support/rust/build-rust-package/default.nix#L161
