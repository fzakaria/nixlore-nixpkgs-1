From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Thu, 13 Jun 2024 10:27:29 +0000
Message-ID: <310617.rc1637977033@nixpkgs.nixlore.dev>
In-Reply-To: <310617.rc1637089697@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.rc1637089697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1637977033
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babeltrace2/default.nix b/pkgs/development/python-modules/babeltrace2/default.nix
> @@ -0,0 +1,17 @@
> +{ toPythonModule
> +, python
> +, babeltrace2
> +, swig
> +}:
> +
> +toPythonModule (babeltrace2.overrideAttrs ({ nativeBuildInputs ? [ ], configureFlags ? [ ], ... }: {

The interface is for covering the differences between v1 and v2. Overriding is used for changes in Python package builds. If we extend the interface from the first commit to also allow conditional building of Python packages (e.g. by adding `enablePython` as you suggest bellow), this would complicate the expression a lot. I find it more manageable to use overrides here.
