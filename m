From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: fix and enable strictDeps
Date: Mon, 06 Jan 2025 09:32:14 +0000
Message-ID: <366755.rc1903915748@nixpkgs.nixlore.dev>
In-Reply-To: <366755.patch.28988d08f431@nixpkgs.nixlore.dev>
References: <366755@nixpkgs.nixlore.dev> <366755.patch.28988d08f431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366755#discussion_r1903915748
X-GitHub-Login: collares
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

Is setting `r_cv_have_curl728` still needed? cURL 8 was rejected by R's configure script at some point (judging by https://github.com/NixOS/nixpkgs/pull/222442), but I don't think that's the case anymore.
