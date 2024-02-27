From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.seq: stop shadowing it
Date: Tue, 27 Feb 2024 03:14:08 +0000
Message-ID: <291416.rc1503579773@nixpkgs.nixlore.dev>
In-Reply-To: <291416.rc1503568945@nixpkgs.nixlore.dev>
References: <291416@nixpkgs.nixlore.dev> <291416.rc1503568945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291416#discussion_r1503579773
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
> @@ -60,12 +60,6 @@ self: let
>          else super.org-transclusion;
>        rcirc-menu = markBroken super.rcirc-menu; # Missing file header
>        cl-lib = null; # builtin
> -      cl-print = null; # builtin

> These are still useful for tools like https://github.com/nix-community/emacs-overlay?tab=readme-ov-file#extra-library-functionality and nix-doom-emacs.

Could you elaborate why they are useful?

`rg` finds nothing for `tle` and `advice` in Nixpkgs, emacs-overlay and nix-doom-emacs.

While there are references for `cl-print`, they are all [guarded][1] by `? null`.  I am not sure how that `? null` is generated, so deleting `cl-print` may cause issues.

To sum up, I think it is safe to delete `tle` and `advice`.  I am also fine with keeping all three of them.  WDYT?

[1]: https://github.com/NixOS/nixpkgs/blob/ba195b10cc77767b2b2ac6e01fb7045f8d29f137/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L1696
