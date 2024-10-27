From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{etcd3,limits}: fix build
Date: Sun, 27 Oct 2024 08:41:33 +0000
Message-ID: <351570.rc1818012663@nixpkgs.nixlore.dev>
In-Reply-To: <351570@nixpkgs.nixlore.dev>
References: <351570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351570#discussion_r1818012663
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aetcd/default.nix b/pkgs/development/python-modules/aetcd/default.nix
> @@ -28,7 +28,8 @@ buildPythonPackage rec {
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace-fail "setuptools_scm==6.3.2" "setuptools_scm"
> +      --replace-fail "setuptools_scm==6.3.2" "setuptools_scm"\
> +      --replace-fail "protobuf>4,<5" "protobuf"

This was already fixed with https://github.com/NixOS/nixpkgs/commit/dcd5f162a6754db89a4a2db44094687cf97dcfac (currently in `staging-next`).
