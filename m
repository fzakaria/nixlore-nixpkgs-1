From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 00:47:51 +0000
Message-ID: <282133.rc1460097468@nixpkgs.nixlore.dev>
In-Reply-To: <282133.r1834137761@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.r1834137761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460097468
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/fastcap/default.nix b/pkgs/applications/science/physics/fastcap/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "fastcap";
> +  version = "2.0-18Sep92";
> +
> +  src = fetchurl {
> +    url = "http://www.rle.mit.edu/cpg/codes/${pname}-${version}.tgz";
> +    sha256 = "0x37vfp6k0d2z3gnig0hbicvi0jp8v267xjnn3z8jdllpiaa6p3k";
> +  };

Hash would need to be recalculated

```suggestion
  src = fetchzip {
    url = "http://www.rle.mit.edu/cpg/codes/fastcap-${version}.tgz";
    hash = "sha256-0x37vfp6k0d2z3gnig0hbicvi0jp8v267xjnn3z8jdllpiaa6p3k";
  };
```
