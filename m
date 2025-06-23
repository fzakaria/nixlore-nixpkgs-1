From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.snappy: init at 3.2
Date: Mon, 23 Jun 2025 00:55:15 +0000
Message-ID: <415184.rc2160557665@nixpkgs.nixlore.dev>
In-Reply-To: <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
References: <415184@nixpkgs.nixlore.dev> <415184.patch.89530810e6de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415184#discussion_r2160557665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -18,9 +23,32 @@ buildPythonPackage rec {
> [...]
>    build-system = [ setuptools-scm ];
>  
> -  dependencies = [ tkinter ];
> +  buildInputs = [ libGL ];
> +
> +  dependencies = [
> +    tkinter
> +    pyopengl

pyopengl isn't listed in upstream's dependencies. The reverse dependencies should depend on it:

> Clients need some other library such as PyOpenGL to make the OpenGL calls from python.
