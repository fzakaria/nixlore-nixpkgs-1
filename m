From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Mon, 19 May 2025 17:54:19 +0000
Message-ID: <390485.rc2096236761@nixpkgs.nixlore.dev>
In-Reply-To: <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2096236761
X-GitHub-Login: panicgh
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

`WITH_ABSEIL` is removed in the commit after the 1.20.0 release. So probably abseil-cpp and the configure flag should be removed from here, too, since they are not future proof. See https://github.com/open-telemetry/opentelemetry-cpp/issues/3116
