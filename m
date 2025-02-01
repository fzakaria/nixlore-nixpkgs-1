From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sparse: move to by-name and modernize
Date: Sat, 01 Feb 2025 20:47:31 +0000
Message-ID: <378371.rc1938342961@nixpkgs.nixlore.dev>
In-Reply-To: <378371.patch.547a3ea57330@nixpkgs.nixlore.dev>
References: <378371@nixpkgs.nixlore.dev> <378371.patch.547a3ea57330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378371#discussion_r1938342961
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/sparse/package.nix b/pkgs/by-name/sp/sparse/package.nix
> @@ -14,13 +14,13 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "sparse";
>    version = "0.6.4";
>  
>    src = fetchurl {
> -    url = "mirror://kernel/software/devel/sparse/dist/${pname}-${version}.tar.xz";
> -    sha256 = "sha256-arKLSZG8au29c1UCkTYKpqs99B9ZIGqb3paQIIpuOHw=";
> +    url = "mirror://kernel/software/devel/sparse/dist/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

```suggestion
    url = "mirror://kernel/software/devel/sparse/dist/sparse-${finalAttrs.version}.tar.xz";
```
