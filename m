From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 07:10:33 +0000
Message-ID: <330589.rc1694129180@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1694126870@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1694126870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694129180
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/elpa.nix b/pkgs/applications/editors/emacs/build-support/elpa.nix
> @@ -3,21 +3,24 @@
> [...]
> +  libBuildHelper = import ./lib-build-helper.nix { inherit lib; };
>  
>  in
>  
> +libBuildHelper.extendMkDerivation { } genericBuild (finalAttrs:
> +
>  { pname
>  , version

This is not a package.  It is a build helper (or builder).

It still works if `version` is removed.  However, as I said above, it should not be removed.

>  These unused parameters serve as the interface and documentation of the build helper, providing information about the expected parameters to both and the Nix interpreter and people reading the Nix expression
