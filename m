From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python312Packages.pyopencl: doCheck with pocl
Date: Thu, 17 Apr 2025 09:23:23 +0000
Message-ID: <398653.rc2048579122@nixpkgs.nixlore.dev>
In-Reply-To: <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev> <398653.patch.1d2a98cee9a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653#discussion_r2048579122
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
> @@ -45,18 +51,28 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      "Dev.getInfo<CL_DEVICE_GLOBAL_MEM_SIZE>()" \
> +      "static_cast<size_t>(Dev.getInfo<CL_DEVICE_GLOBAL_MEM_SIZE>())"
> +  '';
> +
> +  cmakeFlags =
> +    [
> +      # avoid the runtime linker pulling in a different llvm e.g. from graphics drivers
> +      "-DSTATIC_LLVM=ON"

```suggestion
      (lib.cmakeBool "STATIC_LLVM" true)
```
Same for the other flags (`cmakeBook`/`cmakeFeature`)
