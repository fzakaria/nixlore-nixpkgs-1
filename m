From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ethercat: Kernel module, documentation, NixOS module and VM test
Date: Tue, 03 Sep 2024 20:04:04 +0000
Message-ID: <302959.rc1742618960@nixpkgs.nixlore.dev>
In-Reply-To: <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev> <302959.patch.798293f5ace1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959#discussion_r1742618960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
> @@ -57,6 +67,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    make -C doxygen-output/latex
> +    cp -r doxygen-output/latex/refman.pdf $doc/ethercat_ref.pdf
> +
> +    echo "Build LateX manual"
> +    mkdir -p documentation/external
> +    make -C documentation
> +    make -C documentation index
> +    make -C documentation

Not sure if the build time is worth it. Also pdf's could be a bit bigger.
