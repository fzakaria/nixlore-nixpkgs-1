From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 13:51:25 +0000
Message-ID: <330589.rc1694252173@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1694111289@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1694111289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694252173
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -21,21 +21,26 @@
> [...]
>  
> +  libBuildHelper = import ./lib-build-helper.nix { inherit lib; };
> +
>  in
>  
> +libBuildHelper.adaptMkDerivation { } stdenv.mkDerivation (finalAttrs:
> +
>  { pname

indirectly used as `finalAttrs.version` here https://github.com/NixOS/nixpkgs/pull/330589/files#diff-4d0cbd8553ca2ab2a1daac35346bf2ae8322d3d69cf5dc64f1413e84a784a13bR43
