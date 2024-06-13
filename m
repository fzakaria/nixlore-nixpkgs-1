From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Thu, 13 Jun 2024 14:12:09 +0000
Message-ID: <310617.rc1638293779@nixpkgs.nixlore.dev>
In-Reply-To: <310617.rc1637089697@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.rc1637089697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1638293779
X-GitHub-Login: doronbehar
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

> The interface is for covering the differences between v1 and v2. Overriding is used for changes in Python package builds. If we extend the interface from the first commit to also allow conditional building of Python packages (e.g. by adding `enablePython` as you suggest bellow), this would complicate the expression a lot. I find it more manageable to use overrides here.

Personally it feels more complicated to me to use 2 different overriding schemes, and scattering the logic between different files. After all both derivations are built from the same source. I also find it very confusing the `nativeBuildInputs ? []` and `configureFlags ? []` function... What is the value given by reading these? 

If you hadn't had used a function with two attribute sets as arguments it would have been at least more readable.
