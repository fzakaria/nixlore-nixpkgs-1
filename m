From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:37:54 +0000
Message-ID: <336899.rc1729668681@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.e61286763b58@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.e61286763b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729668681
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyosohotwaterapi/default.nix b/pkgs/development/python-modules/pyosohotwaterapi/default.nix
> @@ -28,15 +28,15 @@ buildPythonPackage rec {
>    postPatch = ''
>      # https://github.com/osohotwateriot/apyosohotwaterapi/pull/3
>      substituteInPlace requirements.txt \
> -      --replace "pre-commit" ""
> +      --replace-fail "pre-commit" ""

use `pythonRemoveDeps`
