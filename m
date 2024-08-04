From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 04 Aug 2024 01:30:21 +0000
Message-ID: <330589.rc1702950987@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1694111288@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1694111288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1702950987
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
> @@ -21,21 +21,26 @@ let
> [...]
>    '';
>  
> +  libBuildHelper = import ./lib-build-helper.nix { inherit lib; };
> +
>  in
>  
> +libBuildHelper.adaptMkDerivation { } stdenv.mkDerivation (finalAttrs:
> +

It works now.  Weird.  Sorry for the noise.
