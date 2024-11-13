From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psutil: use placeholder "out" instead of $out
Date: Wed, 13 Nov 2024 19:48:47 +0000
Message-ID: <354785.rc1841072113@nixpkgs.nixlore.dev>
In-Reply-To: <354785.rc1838765541@nixpkgs.nixlore.dev>
References: <354785@nixpkgs.nixlore.dev> <354785.rc1838765541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354785#discussion_r1841072113
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
> @@ -43,15 +43,15 @@ buildPythonPackage rec {
>    # https://github.com/giampaolo/psutil/issues/1715
>    doCheck = !stdenv.hostPlatform.isDarwin;
>  
> +  # Note: $out must be referenced as test import paths are relative
> +  preCheck = ''
> +    appendToVar pytestFlagsArray "$out/${python.sitePackages}/psutil/tests/test_system.py"

Ah, right, sorry. Done.
