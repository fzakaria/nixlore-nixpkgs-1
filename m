From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj-data: add proj-data package and integration support
Date: Thu, 22 Feb 2024 19:59:09 +0000
Message-ID: <290643.rc1499868935@nixpkgs.nixlore.dev>
In-Reply-To: <290643.patch.74783d86d138@nixpkgs.nixlore.dev>
References: <290643@nixpkgs.nixlore.dev> <290643.patch.74783d86d138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290643#discussion_r1499868935
X-GitHub-Login: l0b0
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

Rather than copying the data across, would it be possible to instead install proj-data and *link* to it from this package? That way there's only one way to install proj-data (and only ever one copy of each version), but proj can refer to that package.
