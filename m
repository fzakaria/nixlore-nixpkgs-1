From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdkit: init at 1.40.4
Date: Tue, 08 Oct 2024 08:31:49 +0000
Message-ID: <345918.rc1791440455@nixpkgs.nixlore.dev>
In-Reply-To: <345918.rc1791267744@nixpkgs.nixlore.dev>
References: <345918@nixpkgs.nixlore.dev> <345918.rc1791267744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345918#discussion_r1791440455
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbdkit/package.nix b/pkgs/by-name/nb/nbdkit/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://download.libguestfs.org/nbdkit/${lib.versions.majorMinor finalAttrs.version}-stable/nbdkit-${finalAttrs.version}.tar.gz";
> +    hash = "sha256-hGoc34F7eAvHjdQHxcquNJhpwpL5CLfv2DBZKVmpcpw=";
> +  };
> +
> +  prePatch = ''
> +    # some scripts hardcore /usr/bin/env which is not available in the build env

[copy paste excuse](https://github.com/NixOS/nixpkgs/blob/2d11924c9a56e0f03daa2d665ebf2e857a4eeb28/pkgs/development/libraries/libguestfs/default.nix#L106)
