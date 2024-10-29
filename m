From: "ccdunder" <ccdunder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 19:02:50 +0000
Message-ID: <352029.rc1821391545@nixpkgs.nixlore.dev>
In-Reply-To: <352029.rc1820780290@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev> <352029.rc1820780290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#discussion_r1821391545
X-GitHub-Login: ccdunder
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

> Did you try without this? In theory the shebang will be rewritten to python with the package

TIL. That works. Thanks!
