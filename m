From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libiec61850: Add mbedtls support
Date: Tue, 15 Jul 2025 17:55:16 +0000
Message-ID: <403075.rc2208227083@nixpkgs.nixlore.dev>
In-Reply-To: <403075.patch.6b3a43b31c6a@nixpkgs.nixlore.dev>
References: <403075@nixpkgs.nixlore.dev> <403075.patch.6b3a43b31c6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403075#discussion_r2208227083
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libiec61850/package.nix b/pkgs/by-name/li/libiec61850/package.nix
> @@ -19,15 +20,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    "-DCONFIG_USE_EXTERNAL_MBEDTLS_DYNLIB=ON"
> +    "-DCONFIG_EXTERNAL_MBEDTLS_DYNLIB_PATH=${mbedtls}/lib"
> +    "-DCONFIG_EXTERNAL_MBEDTLS_INCLUDE_PATH=${mbedtls}/include"
> +  ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    mbedtls

I guess it should be in `buildInputs`.
