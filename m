From: "ccdunder" <ccdunder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wprs: Fix missing runtime py dep.
Date: Tue, 29 Oct 2024 15:40:38 +0000
Message-ID: <352029.rc1821086925@nixpkgs.nixlore.dev>
In-Reply-To: <352029.rc1820765389@nixpkgs.nixlore.dev>
References: <352029@nixpkgs.nixlore.dev> <352029.rc1820765389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352029#discussion_r1821086925
X-GitHub-Login: ccdunder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wprs/package.nix b/pkgs/by-name/wp/wprs/package.nix
> @@ -41,6 +50,13 @@ rustPlatform.buildRustPackage rec {
> [...]
>      cp  wprs "$out/bin/wprs"
> +
> +    # wprs is a raw python script that needs a module.
> +    wrapPythonProgramsIn "$out/bin" "${pythonPath}"
> +  '';
> +
> +  passthru.tests.sanity = runCommand "wprs-sanity" { nativeBuildInputs = [ wprs ]; } ''
> +    ${wprs}/bin/wprs -h > /dev/null && touch $out

Yeah I would prefer `testers.testVersion` but the binary doesn't have a version arg.
