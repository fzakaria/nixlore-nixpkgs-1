From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.pyside6-fluent-widgets: init at 1.8.1
Date: Mon, 16 Jun 2025 22:30:00 +0000
Message-ID: <415446.rc2151001952@nixpkgs.nixlore.dev>
In-Reply-To: <415446.rc2150801773@nixpkgs.nixlore.dev>
References: <415446@nixpkgs.nixlore.dev> <415446.rc2150801773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415446#discussion_r2151001952
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix b/pkgs/development/python-modules/pyside6-fluent-widgets/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  version = "1.8.1";
> +  pyproject = true;
> +
> +  src = fetchurl {
> +    # fetchPypi doesn't able to download files whose file names and package names are inconsistent
> +    url = "https://files.pythonhosted.org/packages/f8/69/3be443e8a94d884250658c00441ae4239bbbd2dcff8b1b4a32b82463cbb6/pyside6_fluent_widgets-${version}.tar.gz";
> +    hash = "sha256-PMpbGUFN7bb9jKBF+596x4WLqoHjjNN2gX0c4G+lCHo=";
> +  };

`fetchPypi { pname = "pyside6_fluent_widgets"; version = "1.8.1"; hash = "sha256-PMpbGUFN7bb9jKBF+596x4WLqoHjjNN2gX0c4G+lCHo="; }` seems to work for me?
