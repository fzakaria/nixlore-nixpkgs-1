From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix FreeCAD with Python 3.11
Date: Mon, 30 Oct 2023 23:55:56 +0000
Message-ID: <263599.rc1376913242@nixpkgs.nixlore.dev>
In-Reply-To: <263599.rc1376447457@nixpkgs.nixlore.dev>
References: <263599@nixpkgs.nixlore.dev> <263599.rc1376447457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263599#discussion_r1376913242
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/default.nix b/pkgs/applications/graphics/freecad/default.nix
> @@ -128,8 +128,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  # Python >=3.11 support initializes using the "isolated" config
> +  # way which ignores environment variables. As an alternative we
> +  # could provide all our python packages with the `-P` cli option.
> +  # As of 2023-10-26 HEAD of the main branch (as well as 0.21)
> +  # still requires both of these modifications.
>    preConfigure = ''
>      sed '/putenv("PYTHONPATH/d' -i src/Main/MainGui.cpp
> +    sed 's/PyConfig_InitIsolatedConfig/PyConfig_InitPythonConfig/' -i src/Base/Interpreter.cpp

Since it is editing C++ code, can you please make a patch file instead of using sed?
