From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superlu_dist: init at 9.1.0
Date: Tue, 04 Mar 2025 00:50:27 +0000
Message-ID: <386883.rc1978437949@nixpkgs.nixlore.dev>
In-Reply-To: <386883.patch.a44147316402@nixpkgs.nixlore.dev>
References: <386883@nixpkgs.nixlore.dev> <386883.patch.a44147316402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386883#discussion_r1978437949
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superlu_dist/package.nix b/pkgs/by-name/su/superlu_dist/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +  # Todo: ask for permission of unfree parmetis
> +  withParmetis ? false,
> +}:
> +
> +assert (!blas.isILP64) && (!lapack.isILP64);
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "superlu_dist";

https://repology.org/project/superlu-dist/versions
superlu-dist is mainly adopted by deb based distribution, while other distribution choose superlu_dist
