From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libao: backport upstream patch for `clang-16` support
Date: Tue, 05 Dec 2023 11:34:31 +0000
Message-ID: <272027.rc1415442293@nixpkgs.nixlore.dev>
In-Reply-To: <272027.patch.d2ec10f49a4d@nixpkgs.nixlore.dev>
References: <272027@nixpkgs.nixlore.dev> <272027.patch.d2ec10f49a4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272027#discussion_r1415442293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libao/default.nix b/pkgs/development/libraries/libao/default.nix
> @@ -14,6 +15,15 @@ stdenv.mkDerivation rec {
>      sha256 = "0svgk4sc9kdhcsfyvbvgm5vpbg3sfr6z5rliflrw49v3x2i4vxq5";
>    };
>  
> +  patches = [
> +    # Upstream fix for clang-16 compatibility
> +    (fetchpatch {
> +      name = "clang-16.patch";

```suggestion
    # add header time.h for nanosecond
    (fetchpatch {
      name = "nanosecond-header.patch";
```
nit: the patch adds the correct header to get the function prototype for nanosecond
