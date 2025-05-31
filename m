From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-cpp: version update and extra configurability
Date: Sat, 31 May 2025 18:26:58 +0000
Message-ID: <390485.rc2118150058@nixpkgs.nixlore.dev>
In-Reply-To: <390485.rc2115987126@nixpkgs.nixlore.dev>
References: <390485@nixpkgs.nixlore.dev> <390485.rc2115987126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390485#discussion_r2118150058
X-GitHub-Login: universenox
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

ON does not determine it from compiler flags: https://github.com/open-telemetry/opentelemetry-cpp/blob/main/api/CMakeLists.txt#L62

Also cxxStandard is using values from: https://cmake.org/cmake/help/latest/prop_tgt/CXX_STANDARD.html. If we want to, we can have a separate flag for enabling with_stl, separately from cxx standard.
