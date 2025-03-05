From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 05 Mar 2025 13:20:17 +0000
Message-ID: <367695.rc1981382367@nixpkgs.nixlore.dev>
In-Reply-To: <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev> <367695.patch.b03b26488c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#discussion_r1981382367
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
> @@ -9,46 +8,79 @@
> [...]
>  
> -  patches = [
> -    (fetchpatch {
> -      name = "Extend-Tensile-HIP-ISA-compatibility.patch";
> +  patches =
> +    (lib.optional (!isTensileLite) ./tensile-solutionstructs-perf-fix.diff)
> +    ++ (lib.optional (!isTensileLite) ./tensile-create-library-dont-copy-twice.diff)
> +    ++ (lib.optional (!isTensileLite) (fetchpatch {

```suggestion
    lib.optional (!isTensileLite) ./tensile-solutionstructs-perf-fix.diff
    ++ lib.optional (!isTensileLite) ./tensile-create-library-dont-copy-twice.diff
    ++ lib.optional (!isTensileLite) (fetchpatch {
```
nit: No need to make the code look more complicated than it actually is
