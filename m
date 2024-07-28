From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 07:06:10 +0000
Message-ID: <330589.rc1694126870@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.e64ccec7e762@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.e64ccec7e762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694126870
X-GitHub-Login: inclyc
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

So if we actually remove this line, i.e. `version`, will this package misbehave?
