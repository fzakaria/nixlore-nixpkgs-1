From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsimd: fix cross compilation
Date: Thu, 20 Jun 2024 15:17:03 +0000
Message-ID: <321253.rc1647753141@nixpkgs.nixlore.dev>
In-Reply-To: <321253.rc1647659708@nixpkgs.nixlore.dev>
References: <321253@nixpkgs.nixlore.dev> <321253.rc1647659708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321253#discussion_r1647753141
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/xsimd/default.nix b/pkgs/development/libraries/xsimd/default.nix
> @@ -32,16 +32,17 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake
>    ];
>  
> +  buildInputs = [
> +    doctest

It's needed for building the tests, not only for cross. This only happened to work because the derivation does not set `strictDeps`.
