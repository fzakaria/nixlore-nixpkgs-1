From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Wed, 12 Jun 2024 21:09:09 +0000
Message-ID: <310617.rc1637093539@nixpkgs.nixlore.dev>
In-Reply-To: <310617.r2114214553@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.r2114214553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1637093539
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babeltrace2/default.nix b/pkgs/development/python-modules/babeltrace2/default.nix
> @@ -2,10 +2,32 @@
> [...]
> -  nativeBuildInputs = nativeBuildInputs ++ [ swig ];
> +toPythonModule (babeltrace2.overrideAttrs ({ nativeBuildInputs ? [ ], configureFlags ? [ ], patches ? [ ], ... }: {
> +  nativeBuildInputs = nativeBuildInputs ++ [ swig setuptools ensureNewerSourcesForZipFilesHook ];
> +
> +  patches = patches ++ [
> +    # Patches needed for Python 3.12
> +    (fetchpatch {
> +      # python: Use standalone 'sysconfig' module

These patches too should be squashed to the `init` commits..
