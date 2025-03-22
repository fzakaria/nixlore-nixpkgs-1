From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cudaPackages_12: 12.4 -> 12.8
Date: Sat, 22 Mar 2025 11:15:27 +0000
Message-ID: <390885.rc2008749954@nixpkgs.nixlore.dev>
In-Reply-To: <390885.rc2008740364@nixpkgs.nixlore.dev>
References: <390885@nixpkgs.nixlore.dev> <390885.rc2008740364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390885#discussion_r2008749954
X-GitHub-Login: prusnak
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

Hm, so it seems they are needed, the function expects a string, otherwise the evaluation fails with:

```
       error: assertion '((lib).isString value)' failed
       at /home/stick/work/nixpkgs/lib/strings.nix:1951:5:
         1950|     assert (lib.isString feature);
         1951|     assert (lib.isString value);
             |     ^
         1952|     cmakeOptionType "string" feature value;
```
