From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix and enable strictDeps
Date: Mon, 06 Jan 2025 09:41:56 +0000
Message-ID: <366755.rc1903926874@nixpkgs.nixlore.dev>
In-Reply-To: <366755.rc1903915748@nixpkgs.nixlore.dev>
References: <366755@nixpkgs.nixlore.dev> <366755.rc1903915748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366755#discussion_r1903926874
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -75,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
>        FC="${gfortran}/bin/gfortran" F77="${gfortran}/bin/gfortran"
>        JAVA_HOME="${jdk}"
>        RANLIB=$(type -p ranlib)
> +      CURL_CONFIG="${lib.getExe' (lib.getDev curl) "curl-config"}"
>        r_cv_have_curl728=yes

Though I did not check whether it would be required for a cross build. (texlive does not cross compile)
