From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Add stdenv & CC support for Zig
Date: Fri, 12 Jul 2024 09:39:26 +0000
Message-ID: <318034.rc1675595407@nixpkgs.nixlore.dev>
In-Reply-To: <318034.patch.f822fae2bea3@nixpkgs.nixlore.dev>
References: <318034@nixpkgs.nixlore.dev> <318034.patch.f822fae2bea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318034#discussion_r1675595407
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
> @@ -81,6 +81,13 @@ python3.pkgs.buildPythonApplication rec {
>        url = "https://github.com/mesonbuild/meson/commit/c21b886ba8a60cce7fa56e4be40bd7547129fb00.patch";
>        hash = "sha256-uSilNuSx9yd1cxs0XVLcLw4MOXEd2uIe2g+wk+SBqeU=";
>      })
> +
> +    # Fix meson's detection for zig's linker
> +    (fetchpatch {
> +      name = "linker-support-zig-cc.patch";
> +      url = "https://github.com/mesonbuild/meson/pull/12293.patch";

```suggestion
      url = "https://github.com/mesonbuild/meson/pull/12293/commits/2baae244c995794d9addfe6ed924dfa72f01be82.patch";
```
