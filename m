From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcap: init at 2.0
Date: Sat, 20 Jan 2024 09:16:41 +0000
Message-ID: <282133.rc1460317915@nixpkgs.nixlore.dev>
In-Reply-To: <282133.rc1460097903@nixpkgs.nixlore.dev>
References: <282133@nixpkgs.nixlore.dev> <282133.rc1460097903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282133#discussion_r1460317915
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/fastcap/default.nix b/pkgs/applications/science/physics/fastcap/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  src = fetchurl {
> +    url = "http://www.rle.mit.edu/cpg/codes/${pname}-${version}.tgz";
> +    sha256 = "0x37vfp6k0d2z3gnig0hbicvi0jp8v267xjnn3z8jdllpiaa6p3k";
> +  };
> +
> +  patches = [
> +    ./patches/fastcap-mulGlobal.patch
> +    ./patches/fastcap-mulSetup.patch

I added comments inside the patches. But I'll change the names as well.
The patches are needed to successfully compile the code which is very old (92). Back then it appears that forward declarations were not mandatory. Also, an included library caused a type clash, but the library doesn't seem to be needed as the program works without.
