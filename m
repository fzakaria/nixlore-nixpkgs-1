From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Fri, 30 May 2025 13:59:44 +0000
Message-ID: <390485.rc2115987126@nixpkgs.nixlore.dev>
In-Reply-To: <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.patch.58f9fdb6925d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2115987126
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentelemetry-cpp/package.nix b/pkgs/by-name/op/opentelemetry-cpp/package.nix
> @@ -53,17 +66,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      (lib.cmakeBool "WITH_PROMETHEUS" enablePrometheus)
> +      (lib.cmakeBool "WITH_ELASTICSEARCH" enableElasticSearch)
> +      (lib.cmakeBool "WITH_ZIPKIN" enableZipkin)
> +      (lib.cmakeFeature "OTELCPP_PROTO_PATH" "${opentelemetry-proto}")
> +    ]
> +    ++ lib.optionals (cxxStandard != null) [
> +      (lib.cmakeFeature "CMAKE_CXX_STANDARD" cxxStandard)
> +      (lib.cmakeFeature "WITH_STL" "CXX${cxxStandard}")

Maybe a nit: `WITH_STL` can also be set to `"ON"`, to have the standard be determined by the compiler flags. Maybe it would therefore be better to not assume `cxxStandard` to be prefixed with `CXX`? But it could also be modified later, if someone requests it.

```suggestion
      (lib.cmakeFeature "WITH_STL" "${cxxStandard}")
```
