From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylint-odoo: init at 9.3.3
Date: Mon, 24 Jun 2024 07:35:32 +0000
Message-ID: <295564.rc1650495269@nixpkgs.nixlore.dev>
In-Reply-To: <295564.rc1647683027@nixpkgs.nixlore.dev>
References: <295564@nixpkgs.nixlore.dev> <295564.rc1647683027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295564#discussion_r1650495269
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylint-odoo/default.nix b/pkgs/development/python-modules/pylint-odoo/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +, validators
> +}:
> +buildPythonPackage rec {
> +  pname = "pylint-odoo";
> +  version = "9.0.5";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";

There are however downstream overlays that recover those python versions, such as https://github.com/cachix/nixpkgs-python/.

I think keeping this marker here is helpful for those use cases, and it doesn't seem a big maintenance burden here, just like [upstream inlcudes it too](https://github.com/OCA/pylint-odoo/blob/5f1715872ae50b072d8e1c0d10a31a4d64f2f66a/setup.cfg#L10).
