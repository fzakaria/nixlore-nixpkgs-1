From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plink: init at 2.4.6
Date: Wed, 28 May 2025 14:37:10 +0000
Message-ID: <411057.rc2112082699@nixpkgs.nixlore.dev>
In-Reply-To: <411057.rc2108978928@nixpkgs.nixlore.dev>
References: <411057@nixpkgs.nixlore.dev> <411057.rc2108978928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411057#discussion_r2112082699
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plink/default.nix b/pkgs/development/python-modules/plink/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    repo = "plink";
> +    tag = "${version}_as_released";
> +    hash = "sha256-+WUyQvQY9Fx47GikzJ4gcCpSIjvk5756FP0bDdF6Ack=";
> +  };
> +
> +  build-system = [
> +    setuptools
> +    sphinx

> @noiioiu could you try to remove the sphinx dependency with `substituteInPlace` on the `pyproject.toml`? If it doesn't work just say so and I'll hit the approve button. The package LGTM otherwise 😄

I was able to get it to build without sphinx, but then there is no documentation, and clicking "Help -> Instructions" in the PLink gui tries to open a file that does not exist. Why do you want to remove sphinx?
