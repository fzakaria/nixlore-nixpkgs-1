From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnf-plugins-core: init at 4.4.3
Date: Wed, 13 Dec 2023 22:30:07 +0000
Message-ID: <272997.rc1425952027@nixpkgs.nixlore.dev>
In-Reply-To: <272997.rc1421812945@nixpkgs.nixlore.dev>
References: <272997@nixpkgs.nixlore.dev> <272997.rc1421812945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272997#discussion_r1425952027
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dnf4/default.nix b/pkgs/development/python-modules/dnf4/default.nix
> @@ -10,12 +10,16 @@
> [...]
>  
> +let
> +  pyMajor = lib.head (lib.splitString [ "." ] python.version);
> +in
> +
>  buildPythonPackage rec {
> -  pname = "dnf4";
> +  pname = "dnf4-unwrapped";

I've changed this so that now the wrapper is called `dnf4` in all-packages.nix, and the unwrapped version is `dnf4` in python3Packages. Not sure if this is what you suggested.
