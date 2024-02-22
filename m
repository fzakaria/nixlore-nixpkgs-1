From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj-data: add proj-data package and integration support
Date: Thu, 22 Feb 2024 21:26:56 +0000
Message-ID: <290643.rc1499955419@nixpkgs.nixlore.dev>
In-Reply-To: <290643.rc1499868935@nixpkgs.nixlore.dev>
References: <290643@nixpkgs.nixlore.dev> <290643.rc1499868935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290643#discussion_r1499955419
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -62,10 +62,27 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      withProjData = gridPackages:
> +        let
> +          proj-data = callPackage ./proj-data.nix { gridPackages = gridPackages; };
> +        in
> +        proj.overrideAttrs (final: prev: {
> +          pname = prev.pname + "-with-grid-packages";
> +          postInstall = ''
> +            cp --recursive ${proj-data}/* $out/share/proj/

Unfortunately, this is not possible because `$out/share/proj/` already contains data installed by `proj`. Otherwise I would do a symlink.
