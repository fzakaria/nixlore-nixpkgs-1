From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages: add updateScript's
Date: Mon, 22 Jul 2024 21:40:02 +0000
Message-ID: <329005.rc1687169863@nixpkgs.nixlore.dev>
In-Reply-To: <329005.rc1685882528@nixpkgs.nixlore.dev>
References: <329005@nixpkgs.nixlore.dev> <329005.rc1685882528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329005#discussion_r1687169863
X-GitHub-Login: AndersonTorres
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

I am being overzealous here.
I prefer to be explicit about which packages came from external `pkgs`, while the elisp ones can be kept implicit.

We do not have a package like `emacsPackages.pkg-config` yet, but better safe than sorry.
