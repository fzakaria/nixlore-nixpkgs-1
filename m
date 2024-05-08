From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyrad: fix build failing
Date: Wed, 08 May 2024 22:13:20 +0000
Message-ID: <310187.rc1594759723@nixpkgs.nixlore.dev>
In-Reply-To: <310187.patch.982fe358cae9@nixpkgs.nixlore.dev>
References: <310187@nixpkgs.nixlore.dev> <310187.patch.982fe358cae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310187#discussion_r1594759723
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyrad/default.nix b/pkgs/development/python-modules/pyrad/default.nix
> @@ -28,33 +41,34 @@ buildPythonPackage rec {
> [...]
> -      --replace "def testBindv6(self):" "def dontTestBindv6(self):"
> +      --replace-warn "def testBind(self):" "def dontTestBind(self):" \
> +      --replace-warn "def testBindv6(self):" "def dontTestBindv6(self):" \
> +
> +    # A lot of test methods have been deprecated since Python 3.1
> +    # and have been removed in Python 3.12.
> +    # https://docs.python.org/3/whatsnew/3.11.html#pending-removal-in-python-3-12
> +    substituteInPlace tests/*.py \

we should create PR upstream
