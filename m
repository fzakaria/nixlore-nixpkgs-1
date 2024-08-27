From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.consult-gh: 1.0-unstable-2024-08-11 -> 20240824.2055 (Use from MELPA)
Date: Tue, 27 Aug 2024 06:10:04 +0000
Message-ID: <337635.rc1732195226@nixpkgs.nixlore.dev>
In-Reply-To: <337635.patch.9382b96b1b7a@nixpkgs.nixlore.dev>
References: <337635@nixpkgs.nixlore.dev> <337635.patch.9382b96b1b7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337635#discussion_r1732195226
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
> @@ -15,10 +15,6 @@ lib.packagesFromDirectoryRecursive {
>      inherit (pkgs) codeium;
>    };
>  
> -  consult-gh = callPackage ./manual-packages/consult-gh {

One minor breaking change is that `consult-gh` from MELPA is just a subset of our `manualPackages.consult-gh`: `consult-gh-forge.el` and `consult-gh-embark.el` are not included in the MELPA version.  `consult-gh-embark.el` is going to be added as a separated package to MELPA in https://github.com/melpa/melpa/pull/9147.  `consult-gh-forge.el` will also be added to MELPA as a separated package, but that needs [more work][1].

[1]: https://github.com/melpa/melpa/pull/9118#issuecomment-2287460067
