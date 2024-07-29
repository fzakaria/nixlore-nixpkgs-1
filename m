From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.python-hglib: Remove nose dependency; modernize
Date: Mon, 29 Jul 2024 16:47:14 +0000
Message-ID: <330739.rc1695546782@nixpkgs.nixlore.dev>
In-Reply-To: <330739.rc1694996801@nixpkgs.nixlore.dev>
References: <330739@nixpkgs.nixlore.dev> <330739.rc1694996801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330739#discussion_r1695546782
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glean-parser/default.nix b/pkgs/development/python-modules/glean-parser/default.nix
> @@ -8,43 +8,39 @@
> [...]
>    };
> 
>    postPatch = ''
>      substituteInPlace setup.py \
> -      --replace "pytest-runner" "" \
> -      --replace "MarkupSafe>=1.1.1,<=2.0.1" "MarkupSafe>=1.1.1"
> +      --replace-fail "pytest-runner" ""
>    '';

I've tried using pythonRemoveDeps, and I always get a missing dependency error for the package.
