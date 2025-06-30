From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargoSetupHook, rustc: Force frame pointers for !isx86_32
Date: Mon, 30 Jun 2025 07:46:33 +0000
Message-ID: <420797.rc2174441189@nixpkgs.nixlore.dev>
In-Reply-To: <420797.rc2174432284@nixpkgs.nixlore.dev>
References: <420797@nixpkgs.nixlore.dev> <420797.rc2174432284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420797#discussion_r2174441189
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -105,8 +111,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
> +  ${
> +    if stdenv.hostPlatform.rust.cargoEnvVarTarget != stdenv.targetPlatform.rust.cargoEnvVarTarget then
> +      "CARGO_TARGET_${stdenv.targetPlatform.rust.cargoEnvVarTarget}_RUSTFLAGS"
> +    else
> +      null
> +  } =
> +    rustFlagsFor stdenv.targetPlatform;

wait, i remembered, i didn't do that because i didn't think it handles the cross case right, but i'll check for sure
