From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Mon, 04 Mar 2024 16:41:35 +0000
Message-ID: <293107.rc1511459088@nixpkgs.nixlore.dev>
In-Reply-To: <293107.rc1510579768@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev> <293107.rc1510579768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#discussion_r1511459088
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scalene/default.nix b/pkgs/development/python-modules/scalene/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-warn "pynvml>=11.0.0,<11.5" "pynvml~=11.5.0"
> +    substituteInPlace requirements.txt \
> +      --replace-warn "pynvml~=11.0.0" "pynvml~=11.5.0"
> +  '';
> +

Two of the repos are source-only C/C++ and the third is Cython. There's a small bit of C/C++ code being built via a makefile. 

https://github.com/emeryberger/Heap-Layers
https://github.com/mpaland/printf
https://github.com/plasma-umass/crdp

How does this sound:

1.  Download the first two as source packages.
2.  Install the third into nixpkgs
3.  Patch the Makefile to remove the downloads and use the downloaded source packages
