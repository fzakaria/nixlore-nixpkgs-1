From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform: fix cargoSetupHook for cross-compiling
Date: Thu, 16 Jan 2025 08:48:29 +0000
Message-ID: <374220.rc1918056824@nixpkgs.nixlore.dev>
In-Reply-To: <374220.rc1918047918@nixpkgs.nixlore.dev>
References: <374220@nixpkgs.nixlore.dev> <374220.rc1918047918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374220#discussion_r1918056824
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/default.nix b/pkgs/build-support/rust/hooks/default.nix
> @@ -67,11 +67,11 @@
>          cargoConfig = ''
>            [target."${stdenv.buildPlatform.rust.rustcTarget}"]
>            "linker" = "${rust.envVars.ccForBuild}"
> -          ${lib.optionalString (stdenv.buildPlatform.config != stdenv.hostPlatform.config) ''
> -            [target."${stdenv.hostPlatform.rust.rustcTarget}"]
> -            "linker" = "${rust.envVars.ccForHost}"
> +          ${lib.optionalString (stdenv.hostPlatform.config != stdenv.targetPlatform.config) ''
> +          [target."${stdenv.targetPlatform.rust.rustcTarget}"]

Ah, reading your original issue it might make more sense, if the cargoSetupHook is shifted by one phase due to being used in nativeBuildInputs.
But I'd like to have some examples of how the values compare before and after this change for some native and some pkgsCross derivation.
