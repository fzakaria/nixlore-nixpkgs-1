From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Revert "cosmic-*: use mold linker"
Date: Tue, 08 Apr 2025 09:01:07 +0000
Message-ID: <397041.rc2032736479@nixpkgs.nixlore.dev>
In-Reply-To: <397041.patch.79284b5e5a4c@nixpkgs.nixlore.dev>
References: <397041@nixpkgs.nixlore.dev> <397041.patch.79284b5e5a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397041#discussion_r2032736479
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-launcher/package.nix b/pkgs/by-name/co/cosmic-launcher/package.nix
> @@ -1,70 +1,62 @@
> [...]
> +    "prefix"
> +    (placeholder "out")
> +    "--set"
> +    "bin-src"
> +    "target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/cosmic-launcher"
> +  ];
> +
> +  passthru.updateScript = nix-update-script {

This shouldn't be removed

```suggestion
  ];
  
  env."CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS" = "--cfg tokio_unstable";

  passthru.updateScript = nix-update-script {
```
