From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.textnets: 0.9.3 -> 0.9.4
Date: Fri, 01 Mar 2024 16:43:29 +0000
Message-ID: <291938.rc1509250460@nixpkgs.nixlore.dev>
In-Reply-To: <291938.rc1509207879@nixpkgs.nixlore.dev>
References: <291938@nixpkgs.nixlore.dev> <291938.rc1509207879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291938#discussion_r1509250460
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -59,10 +63,22 @@ buildPythonPackage rec {
>      "textnets"
>    ];
>  
> +  # Enables the package to find the cythonized .so files during testing. See #255262
> +  preCheck = ''
> +    python setup.py build_ext --inplace

Oh, now I see! Yes, rm -r textnets works. (This was _supposed_ to be a sinple version bump. Hah.)
