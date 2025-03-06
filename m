From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 06 Mar 2025 06:46:30 +0000
Message-ID: <329213.rc1982782800@nixpkgs.nixlore.dev>
In-Reply-To: <329213.rc1982769376@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.rc1982769376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1982782800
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

or can we delete `no_scotch` here https://develop.openfoam.com/Development/openfoam/-/blob/OpenFOAM-v2412/wmake/scripts/have_scotch?ref_type=tags#L423 and passthrough env variables like HAVE_SCOTCH SCOTCH_ARCH_PATH
