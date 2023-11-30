From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.fpdf2: init at 2.7.6
Date: Thu, 30 Nov 2023 08:05:09 +0000
Message-ID: <271076.rc1410287977@nixpkgs.nixlore.dev>
In-Reply-To: <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
References: <271076@nixpkgs.nixlore.dev> <271076.patch.748843b8a825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271076#discussion_r1410287977
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fpdf2/default.nix b/pkgs/development/python-modules/fpdf2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, fetchPypi
> +, fonttools
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fpdf2";
> +  version = "2.7.6";
> +  format = "setuptools";

Could you please use `pyproject = true` instead?
If we set `format = "setuptools"`, the builder uses a legacy installer.
