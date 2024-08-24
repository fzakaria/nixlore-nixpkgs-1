From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 02:33:54 +0000
Message-ID: <336899.rc1729667136@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.9ab933e191fe@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.9ab933e191fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729667136
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix b/pkgs/development/python-modules/snakemake-storage-plugin-xrootd/default.nix
> @@ -24,12 +24,12 @@ buildPythonPackage rec {
>    # xrootd<6.0.0,>=5.6.4 not satisfied by version 5.7rc20240303
>    postPatch = ''
>      substituteInPlace pyproject.toml \
> -      --replace 'xrootd = "^5.6.4"' ""
> +      --replace-fail 'xrootd = "^5.6.4"' ""

use `pythonRemoveDeps`
