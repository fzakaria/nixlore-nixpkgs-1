From: "dtsykunov" <dtsykunov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.dgl: init at 1.1.3
Date: Mon, 17 Jun 2024 20:56:40 +0000
Message-ID: <319786.rc1643422033@nixpkgs.nixlore.dev>
In-Reply-To: <319786.rc1641974862@nixpkgs.nixlore.dev>
References: <319786@nixpkgs.nixlore.dev> <319786.rc1641974862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319786#discussion_r1643422033
X-GitHub-Login: dtsykunov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dgl/default.nix b/pkgs/development/python-modules/dgl/default.nix
> @@ -0,0 +1,261 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "sha256-FQxfyHPvqI1x4b3byCrTAf11El2MNOXtb5/jx66Yve4=";
> +    fetchSubmodules = true;
> +  };
> +
> +  patches = [
> +    ./dlpack_convert.patch

Unfortunately, there is no patch for this in the repo for dgl. However, I was able to get rid of this patch by providing a `CXXFLAGS` environment variable to the build.
