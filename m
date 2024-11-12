From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psutil: use placeholder "out" instead of $out
Date: Tue, 12 Nov 2024 21:01:11 +0000
Message-ID: <354785.rc1838765541@nixpkgs.nixlore.dev>
In-Reply-To: <354785.patch.17a4a3632194@nixpkgs.nixlore.dev>
References: <354785@nixpkgs.nixlore.dev> <354785.patch.17a4a3632194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354785#discussion_r1838765541
X-GitHub-Login: dotlambda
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

Why not use
```suggestion
    appendToVar pytestFlagsArray "${placeholder "out"}/${python.sitePackages}/psutil/tests/test_system.py"
```
?
Can we can keep using `pytestFlagsArray` with that change?
