From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.vxi11: drop nose dependency
Date: Sat, 27 Jul 2024 00:31:12 +0000
Message-ID: <329994.rc1693707391@nixpkgs.nixlore.dev>
In-Reply-To: <329994.patch.67e13a134c47@nixpkgs.nixlore.dev>
References: <329994@nixpkgs.nixlore.dev> <329994.patch.67e13a134c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329994#discussion_r1693707391
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vxi11/default.nix b/pkgs/development/python-modules/vxi11/default.nix
> @@ -17,10 +18,23 @@ buildPythonPackage rec {
> [...]
> -  nativeCheckInputs = [ nose ];
> -  checkPhase = ''
> -    nosetests
> -  '';
> +  patches = [
> +    # set of patches from python-ivi/python-vxi11#47
> +
> +    # Fix depreciation warning

Nit:
```suggestion
    # Fix deprecation warning
```
