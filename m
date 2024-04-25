From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] missidentify: init at 1.0
Date: Thu, 25 Apr 2024 05:48:13 +0000
Message-ID: <289535.rc1578903018@nixpkgs.nixlore.dev>
In-Reply-To: <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
References: <289535@nixpkgs.nixlore.dev> <289535.patch.265c3d737ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289535#discussion_r1578903018
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/missidentify/missidentify/missidentify-${finalAttrs.version}/missidentify-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-nnIRN8hpKM0IZCe0HUrrJGrxvBYKeBmdU168rlo8op0=";
> +  };
> +
> +  patches = [
> +    # define PATH_MAX variable to fix a FTBFS in Hurd.
> +    (fetchpatch {

`fetchpatch` is only needed over `fetchurl` when the patch is dynamically generated from a source control system. This seems to be a static file so `fetchurl` should be fine.
