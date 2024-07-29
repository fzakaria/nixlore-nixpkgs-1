From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pycdio: drop nose dependency
Date: Mon, 29 Jul 2024 11:20:28 +0000
Message-ID: <330695.rc1695044032@nixpkgs.nixlore.dev>
In-Reply-To: <330695.rc1694343342@nixpkgs.nixlore.dev>
References: <330695@nixpkgs.nixlore.dev> <330695.rc1694343342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330695#discussion_r1695044032
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycdio/default.nix b/pkgs/development/python-modules/pycdio/default.nix
> @@ -29,23 +32,33 @@ buildPythonPackage rec {
> [...]
>      ./setup.py install_lib -d .
> -    nosetests
> +
> +    substituteInPlace test/test-cdtext.py \
> +      --replace-fail "assertEquals" "assertEqual"
>    '';
>  
> +  pytestFlagsArray = [

I'm more in favor to keep them in `pytestFlagsArray` rather than trying to patch the filenames
