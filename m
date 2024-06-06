From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ldc: 1.36.0 -> 1.38.0, clean up
Date: Thu, 06 Jun 2024 00:59:03 +0000
Message-ID: <293417.rc1628603214@nixpkgs.nixlore.dev>
In-Reply-To: <293417.patch.ad4a42b2ce50@nixpkgs.nixlore.dev>
References: <293417@nixpkgs.nixlore.dev> <293417.patch.ad4a42b2ce50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293417#discussion_r1628603214
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ldc/bootstrap.nix b/pkgs/development/compilers/ldc/bootstrap.nix
> @@ -8,4 +12,39 @@ callPackage ./binary.nix {
> [...]
> +in stdenv.mkDerivation {
> +  pname = "ldc-bootstrap";
> +  inherit version;
> +
> +  src = fetchurl rec {
> +    name = "ldc2-${version}-${OS}-${ARCH}.tar.xz";
> +    url = "https://github.com/ldc-developers/ldc/releases/download/v${version}/${name}";
> +    sha256 = hashes."${OS}-${ARCH}" or (throw "missing bootstrap sha256 for ${OS}-${ARCH}");

```suggestion
    hash = hashes."${OS}-${ARCH}" or (throw "missing bootstrap hash for ${OS}-${ARCH}");
```
