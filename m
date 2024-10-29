From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 13:36:24 +0000
Message-ID: <352029.rc1820814793@nixpkgs.nixlore.dev>
In-Reply-To: <352029.rc1820780290@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev> <352029.rc1820780290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#discussion_r1820814793
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
> @@ -41,6 +50,13 @@ rustPlatform.buildRustPackage rec {
>  
>    preFixup = ''
>      cp  wprs "$out/bin/wprs"
> +
> +    # wprs is a raw python script that needs a module.
> +    wrapPythonProgramsIn "$out/bin" "${pythonPath}"

It works without `wrapPythonProgramsIn "$out/bin" "${pythonPath}"`.
it seems like `python3.pkgs.wrapPython` is not needed either?
I built it again with just adding the python3.withPackages line to buildInputs and it doesn't give the error.
