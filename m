From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: parameterize native compilation patch
Date: Wed, 06 Nov 2024 19:23:40 +0000
Message-ID: <353137.rc1831592988@nixpkgs.nixlore.dev>
In-Reply-To: <353137.rc1828203534@nixpkgs.nixlore.dev>
References: <353137@nixpkgs.nixlore.dev> <353137.rc1828203534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353137#discussion_r1831592988
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
> @@ -4,8 +4,8 @@
>  }:
>  
>  let
> -  mkArgs = { pname, version, variant, patches ? _: [ ], rev, hash }: {
> -    inherit pname version variant patches;
> +  mkArgs = { pname, version, variant, templateNativeCompDriverOptionsPatch, patches ? _: [ ], rev, hash }: {
> +    inherit pname version variant templateNativeCompDriverOptionsPatch patches;

Well, given that we are passing the same patch to the same version of both `emacs` and `emacs-macport`, now I think it is better to not moving the patch into `mkArgs` from `make-emacs.nix`.
