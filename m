From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.cask: use melpaBuild
Date: Tue, 03 Sep 2024 05:47:30 +0000
Message-ID: <338010.rc1741460741@nixpkgs.nixlore.dev>
In-Reply-To: <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
References: <338010@nixpkgs.nixlore.dev> <338010.patch.eb93347a3b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338010#discussion_r1741460741
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -1,30 +1,42 @@
> [...]
>  
> -  nativeBuildInputs = [ emacs ];
> -  buildInputs = [
> -    bash
> -    python3
> -  ]
> -  ++ (with emacs.pkgs; [
> +  packageRequires = [

Where do you find these dependencies?  Maybe an update is needed.

It seems these listed packages are not referenced anywhere in the cask source code:
- dash
- ecukes
- el-mock
- ert-async
- ert-runner
- noflet
- servant
- shell-split-string

While, these referenced packages are not listed here:
- commander
- epl
- shut-up
