From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] missidentify: init at 1.0
Date: Sat, 27 Apr 2024 07:37:39 +0000
Message-ID: <289535.rc1581751436@nixpkgs.nixlore.dev>
In-Reply-To: <289535.rc1581750264@nixpkgs.nixlore.dev>
References: <289535@nixpkgs.nixlore.dev> <289535.rc1581750264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289535#discussion_r1581751436
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/missidentify/package.nix b/pkgs/by-name/mi/missidentify/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/missidentify/missidentify/missidentify-${finalAttrs.version}/missidentify-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-nnIRN8hpKM0IZCe0HUrrJGrxvBYKeBmdU168rlo8op0=";
> +  };
> +
> +  patches = [
> +    # define PATH_MAX variable to fix a FTBFS in Hurd.
> +    (fetchurl {

For static patches it is recommended to use fetchurl instead of fetchpatch (that is for dynamic patches).
