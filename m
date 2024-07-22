From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 21:54:23 +0000
Message-ID: <329005.rc1687180430@nixpkgs.nixlore.dev>
In-Reply-To: <329005.rc1685882528@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev> <329005.rc1685882528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1687180430
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -29,7 +29,9 @@ in
>  
>    el-easydraw = callPackage ./manual-packages/el-easydraw { };
>  
> -  elisp-ffi = callPackage ./manual-packages/elisp-ffi { };
> +  elisp-ffi = callPackage ./manual-packages/elisp-ffi {
> +    inherit (pkgs) libffi pkg-config;
> +  };

Actually, this change is semantically significant.  Before, arguments like `libffi` are from [`pkgs'`][1] which cannot be `override`ed.  With this change applied, arguments like `libffi` are from [`pkgs`][2] which can be `override`ed.  So theoretically this change can cause breakage if users `override` `pkgs` to an attrset not containing needed arguments like `libffi`.

An example of `override` which **does not** override `pkgs` can be found at [emacs-overlay][3].

[1]: https://github.com/NixOS/nixpkgs/blob/7c3a071a4c1cbb4d5628d1abb2cad5fc01898740/pkgs/top-level/emacs-packages.nix#L55
[2]: https://github.com/NixOS/nixpkgs/blob/7c3a071a4c1cbb4d5628d1abb2cad5fc01898740/pkgs/top-level/emacs-packages.nix#L56
[3]: https://github.com/nix-community/emacs-overlay/blob/7164cf7ca4318ffad776682ef8cf8aa9e24a1216/overlays/package.nix#L28
