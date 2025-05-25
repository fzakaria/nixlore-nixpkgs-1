From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Sun, 25 May 2025 09:22:08 +0000
Message-ID: <390485.rc2106139025@nixpkgs.nixlore.dev>
In-Reply-To: <390485.rc2096236761@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.rc2096236761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2106139025
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -53,17 +67,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "-DWITH_ZIPKIN=ON"
> -    "-DWITH_BENCHMARK=OFF"
> -    "-DOTELCPP_PROTO_PATH=${opentelemetry-proto}"
> -  ];
> +  cmakeFlags =
> +    [
> +      (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +      (lib.cmakeBool "WITH_ABSEIL" true)

Thanks, done.
