From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pgpy: fix build
Date: Fri, 27 Dec 2024 08:23:00 +0000
Message-ID: <368110.rc1898353611@nixpkgs.nixlore.dev>
In-Reply-To: <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
References: <368110@nixpkgs.nixlore.dev> <368110.patch.777b711efc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368110#discussion_r1898353611
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pgpy/default.nix b/pkgs/development/python-modules/pgpy/default.nix
> @@ -24,24 +25,30 @@ buildPythonPackage rec {
> [...]
>      pyasn1
> +    standard-imghdr
>      cryptography
>    ];
>  
> +  postPatch = ''
> +    substituteInPlace tests/test_10_exceptions.py \
> +      --replace-fail ", 512" ", 1024" # We need longer test key because pgp deprecated length=512

Should we create issue upstream?
