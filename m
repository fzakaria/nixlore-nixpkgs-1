From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdi: 1.9.2 -> 1.13.0
Date: Fri, 11 Dec 2026 10:58:06 +0000
Message-ID: <600633.rc4886712984@nixpkgs.nixlore.dev>
In-Reply-To: <600633.patch.2d568bc88f0f@nixpkgs.nixlore.dev>
References: <600633@nixpkgs.nixlore.dev> <600633.patch.2d568bc88f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600633#discussion_r4886712984
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211105806.zPfjYeL1ZIumZAESbXD8k4-C_OaWz3mVBucLCxX5dKI@z>

> diff --git a/pkgs/by-name/pd/pdi/package.nix b/pkgs/by-name/pd/pdi/package.nix
> @@ -72,12 +56,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    netcdf
>      spdlog
>    ];
>  
>    cmakeFlags = [
>      # Force using nix gbenchmark instead of vendored version
>      (lib.cmakeFeature "USE_benchmark" "SYSTEM")
> +    (lib.cmakeFeature "BUILD_NETCDF_PARALLEL" "OFF")

```suggestion
    (lib.cmakeBool "BUILD_NETCDF_PARALLEL" false)
```
