From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {yoda,lhapdf,fastnlo-toolkit}: fix and enable strictDeps
Date: Thu, 19 Dec 2024 21:28:42 +0000
Message-ID: <366449.rc1893168542@nixpkgs.nixlore.dev>
In-Reply-To: <366449.patch.5b93a4e3759d@nixpkgs.nixlore.dev>
References: <366449@nixpkgs.nixlore.dev> <366449.patch.5b93a4e3759d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366449#discussion_r1893168542
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fastnlo-toolkit/package.nix b/pkgs/by-name/fa/fastnlo-toolkit/package.nix
> @@ -35,6 +35,11 @@ stdenv.mkDerivation rec {
>      ./yoda2_support.patch
>    ];
>  
> +  nativeBuildInputs = [
> +    lhapdf # lhapdf-config
> +    yoda # yoda-config

I don't quite understand this. If "\*-config" utilities come from "depsBuildHost", then `gfortran` should be here too. But then how strictDeps doesn't prevent gfortran from being found, but "\*-config" utilities need this?
