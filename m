From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spsdk: 2.2.1 -> 2.4.0
Date: Wed, 27 Nov 2024 15:49:23 +0000
Message-ID: <359513.rc1860900183@nixpkgs.nixlore.dev>
In-Reply-To: <359513.patch.726322087086@nixpkgs.nixlore.dev>
References: <359513@nixpkgs.nixlore.dev> <359513.patch.726322087086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359513#discussion_r1860900183
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
> @@ -23,30 +31,41 @@
> [...]
> 
> -  build-system = [ setuptools-scm ];
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "setuptools>=72.1,<74" "setuptools"
> +
> +    substituteInPlace setup.py \
> +      --replace-fail "setuptools>=72.1,<74" "setuptools"

Why do we have the dependency twice? 🤔
