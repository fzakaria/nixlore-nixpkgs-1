From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Sat, 31 May 2025 18:35:42 +0000
Message-ID: <390485.rc2118156918@nixpkgs.nixlore.dev>
In-Reply-To: <390485.rc2115979217@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.rc2115979217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2118156918
X-GitHub-Login: universenox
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

I'm not sure whether that's true in general. I recall enabling it to address something in particular as a consumer; I'll want to revisit this comment after reproducing that. But, just a thought: CMAKE_CXX_STANDARD will ensure the compiler uses one version, and WITH_STL will enable certain headers by setting OPENTELEMETRY_STL_VERSION, which is used inside the opentelemetry headers. So if WITH_STL is enabled, I believe both should be set to be matching.
