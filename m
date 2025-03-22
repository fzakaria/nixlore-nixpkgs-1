From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages_12: 12.4 -> 12.8
Date: Sat, 22 Mar 2025 10:15:58 +0000
Message-ID: <390885.rc2008740364@nixpkgs.nixlore.dev>
In-Reply-To: <390885.patch.80632f16c262@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev> <390885.patch.80632f16c262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885#discussion_r2008740364
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/onnxruntime/default.nix b/pkgs/development/libraries/onnxruntime/default.nix
> @@ -178,27 +178,27 @@ effectiveStdenv.mkDerivation rec {
> [...]
> -    "-DFETCHCONTENT_SOURCE_DIR_ONNX=${onnx}"
> -    "-DFETCHCONTENT_SOURCE_DIR_RE2=${re2.src}"
> -    "-DFETCHCONTENT_SOURCE_DIR_SAFEINT=${safeint}"
> -    "-DFETCHCONTENT_TRY_FIND_PACKAGE_MODE=ALWAYS"
> +    (lib.cmakeBool "ABSL_ENABLE_INSTALL" true)
> +    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
> +    (lib.cmakeBool "FETCHCONTENT_QUIET" false)
> +    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL_CPP" "${abseil-cpp_202407.src}")

```suggestion
    (lib.cmakeFeature "FETCHCONTENT_SOURCE_DIR_ABSEIL_CPP" abseil-cpp_202407.src)
```
Are all those string interpolations needed?
