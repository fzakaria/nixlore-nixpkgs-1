From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python311Packages.babeltrace: init at 1.5.11
Date: Wed, 12 Jun 2024 21:07:48 +0000
Message-ID: <310617.rc1637091940@nixpkgs.nixlore.dev>
In-Reply-To: <310617.r2114214553@nixpkgs.nixlore.dev>
References: <310617@nixpkgs.nixlore.dev> <310617.r2114214553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310617#discussion_r1637091940
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/babeltrace/default.nix b/pkgs/development/python-modules/babeltrace/default.nix
> @@ -9,6 +9,10 @@ toPythonModule (babeltrace.overrideAttrs ({ nativeBuildInputs ? [ ], configureFl
>  
>    configureFlags = configureFlags ++ [ "--enable-python-bindings" ];
>  
> +  # Nix treats nativeBuildInputs specially for cross-compilation, but in this
> +  # case, cross-compilation is accounted for explicitly. Using the variables
> +  # ensures that the platform setup isn't messed with further. It also allows
> +  # regular Python to be added in the future if it is ever needed.

This comment should be fixed up to the `python3Packages.` commits.
