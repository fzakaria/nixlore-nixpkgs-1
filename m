From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 16:47:08 +0000
Message-ID: <282133.rc1460542112@nixpkgs.nixlore.dev>
In-Reply-To: <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.patch.f948faf059f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460542112
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastcap/package.nix b/pkgs/by-name/fa/fastcap/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fastcap";
> +  version = "2.0-18Sep92";
> +
> +  src = fetchzip {
> +    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${version}.tgz";

Consider using the `finalAttrs` pattern. It helps making the derivation easier to override.

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "fastcap";
  version = "2.0-18Sep92";

  src = fetchzip {
    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${finalAttrs.version}.tgz";
```
