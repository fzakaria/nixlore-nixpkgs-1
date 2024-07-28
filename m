From: "nixf-tidy-review" <nixf-tidy-review@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Sun, 28 Jul 2024 06:36:56 +0000
Message-ID: <330589.rc1694111294@nixpkgs.nixlore.dev>
In-Reply-To: <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.patch.5805cf21a8b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1694111294
X-GitHub-Login: nixf-tidy-review
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/trivial.nix b/pkgs/applications/editors/emacs/build-support/trivial.nix
> @@ -2,9 +2,19 @@
> [...]
> +  libBuildHelper = import ./lib-build-helper.nix { inherit lib; };
> +in
>  
> -callPackage ./generic.nix envargs ({
> +libBuildHelper.extendMkDerivation { } (callPackage ./generic.nix envargs) (finalAttrs:
> +
> +{ pname
> +, version

definition `version` is not used
