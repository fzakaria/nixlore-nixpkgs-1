From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python10Packages.hatch-vcs: fix broken hatch-vcs on pythons 39 and 310
Date: Sat, 15 Jun 2024 12:08:29 +0000
Message-ID: <320039.rc1641103719@nixpkgs.nixlore.dev>
In-Reply-To: <320039.patch.b1264a006d1d@nixpkgs.nixlore.dev>
References: <320039@nixpkgs.nixlore.dev> <320039.patch.b1264a006d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320039#discussion_r1641103719
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatch-vcs/default.nix b/pkgs/development/python-modules/hatch-vcs/default.nix
> @@ -38,6 +37,10 @@ buildPythonPackage rec {
>      # incompatible with setuptools-scm>=7
>      # https://github.com/ofek/hatch-vcs/issues/8
>      "test_write"
> +    # https://github.com/pypa/setuptools_scm/issues/1038, fixed in setuptools_scm@8.1.0
> +    "test_basic"
> +    "test_root"
> +    "test_metadata"

If they only break 3.10 and older, then they shouldn't be disabled for all versions.
