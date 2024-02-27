From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.seq: stop shadowing it
Date: Tue, 27 Feb 2024 02:54:14 +0000
Message-ID: <291416.rc1503568945@nixpkgs.nixlore.dev>
In-Reply-To: <291416.patch.a9cfbfda7f33@nixpkgs.nixlore.dev>
References: <291416@nixpkgs.nixlore.dev> <291416.patch.a9cfbfda7f33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291416#discussion_r1503568945
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -60,12 +60,6 @@ self: let
>          else super.org-transclusion;
>        rcirc-menu = markBroken super.rcirc-menu; # Missing file header
>        cl-lib = null; # builtin
> -      cl-print = null; # builtin

Don't "clean up" old declarations. These are still useful for tools like https://github.com/nix-community/emacs-overlay?tab=readme-ov-file#extra-library-functionality and nix-doom-emacs.
