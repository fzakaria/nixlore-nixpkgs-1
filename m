From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Fri, 13 Jun 2025 18:07:05 +0000
Message-ID: <390485.rc2145713234@nixpkgs.nixlore.dev>
In-Reply-To: <390485.rc2115979217@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.rc2115979217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2145713234
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -53,17 +66,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (lib.cmakeBool "WITH_OTLP_GRPC" enableGrpc)
> +      (lib.cmakeBool "WITH_PROMETHEUS" enablePrometheus)
> +      (lib.cmakeBool "WITH_ELASTICSEARCH" enableElasticSearch)
> +      (lib.cmakeBool "WITH_ZIPKIN" enableZipkin)
> +      (lib.cmakeFeature "OTELCPP_PROTO_PATH" "${opentelemetry-proto}")
> +    ]
> +    ++ lib.optionals (cxxStandard != null) [
> +      (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)

I will not insist on removing CMAKE_CXX_STANDARD. I think having it does no harm.
