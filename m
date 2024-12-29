From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arj: fix build
Date: Sun, 29 Dec 2024 12:36:59 +0000
Message-ID: <369014.rc1899123178@nixpkgs.nixlore.dev>
In-Reply-To: <369014.patch.60f796c8b086@nixpkgs.nixlore.dev>
References: <369014@nixpkgs.nixlore.dev> <369014.patch.60f796c8b086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369014#discussion_r1899123178
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arj/package.nix b/pkgs/by-name/ar/arj/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  postPatch =
> +    lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      substituteInPlace environ.c \
> +          --replace "  #include <sys/statfs.h>" "  #include <sys/mount.h>"
> +    ''
> +    + ''
> +      tar -xvf ${finalAttrs.versionPatch}

Would replacing `fetchurl` with e.g. `fetchzip` remove the need of this explicit `tar` step?
