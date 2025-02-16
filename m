From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.4 -> 2025.6.1
Date: Sun, 16 Feb 2025 20:52:02 +0000
Message-ID: <380203.rc1957411832@nixpkgs.nixlore.dev>
In-Reply-To: <380203.patch.912bc9a0f0fb@nixpkgs.nixlore.dev>
References: <380203@nixpkgs.nixlore.dev> <380203.patch.912bc9a0f0fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380203#discussion_r1957411832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shader-slang/package.nix b/pkgs/by-name/sh/shader-slang/package.nix
> @@ -125,12 +131,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Currently depends on unreleased op type `SpvOpTypeNodePayloadArrayAMDX`,
> -    # which will be included in next release >1.3.296
> -    ++ lib.optional (lib.versionAtLeast spirv-headers.version "1.3.297.0") "-DSLANG_USE_SYSTEM_SPIRV_HEADERS=ON"
> +    ++ (lib.optionals devendorSpirvHeaders [
> +      "-DSLANG_SPIRV_HEADERS_INCLUDE_DIR=${spirv-headers}/include"
> +      "-DSLANG_USE_SYSTEM_SPIRV_HEADERS=ON"
> +    ])
>      ++ (lib.optionals withGlslang [

```suggestion
    ++ lib.optionals devendorSpirvHeaders [
      "-DSLANG_SPIRV_HEADERS_INCLUDE_DIR=${spirv-headers}/include"
      "-DSLANG_USE_SYSTEM_SPIRV_HEADERS=ON"
    ]
    ++ lib.optionals withGlslang [
```
