From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygtfs: drop nose dependency
Date: Sun, 28 Jul 2024 15:46:07 +0000
Message-ID: <330504.rc1694272536@nixpkgs.nixlore.dev>
In-Reply-To: <330504.patch.44244f71c810@nixpkgs.nixlore.dev>
References: <330504@nixpkgs.nixlore.dev> <330504.patch.44244f71c810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330504#discussion_r1694272536
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygtfs/default.nix b/pkgs/development/python-modules/pygtfs/default.nix
> @@ -3,42 +3,34 @@
> [...]
>  
> -  postPatch = ''
> -    # https://github.com/jarondl/pygtfs/pull/72
> -    substituteInPlace setup.py \
> -      --replace "pytz>=2012d" "pytz"
> -  '';
> -
>    nativeBuildInputs = [ setuptools-scm ];

This should be in `build-system` (and you might want to list `setuptools` itself as well to be explicit, but it’s not required).
