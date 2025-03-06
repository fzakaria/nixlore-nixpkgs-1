From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 06 Mar 2025 06:33:58 +0000
Message-ID: <329213.rc1982769376@nixpkgs.nixlore.dev>
In-Reply-To: <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1982769376
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-com/generic.nix b/pkgs/by-name/op/openfoam-com/generic.nix
> @@ -0,0 +1,270 @@
> [...]
> +        --replace-fail "local incName=\"boost/version.hpp\"" \
> +            " \
> +            export HAVE_BOOST=true \
> +            BOOST_ARCH_PATH="${boost.dev}" \
> +            BOOST_INC_DIR="${boost.dev}/include" \
> +            BOOST_LIB_DIR="${boost}/lib" \
> +            " \
> +        --replace-fail "local libName=\"libboost_system\"" \ "return 0"

can we use a patch file like https://github.com/NixOS/nixpkgs/blob/d69ab0d71b22fa1ce3dbeff666e6deb4917db049/pkgs/by-name/pe/petsc/package.nix#L93
