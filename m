From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: builtins.fromJSON (builtins.readFile X) -> lib.importJSON
Date: Fri, 11 Jul 2025 10:37:47 +0000
Message-ID: <423270.rc2200361633@nixpkgs.nixlore.dev>
In-Reply-To: <423270.patch.c79c94eca575@nixpkgs.nixlore.dev>
References: <423270@nixpkgs.nixlore.dev> <423270.patch.c79c94eca575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423270#discussion_r2200361633
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
> @@ -21,14 +21,12 @@
> [...]
> -in
> -
>  { lib, pkgs }:
>  variant: self:
>  let
> +  # Read ./recipes-archive-melpa.json in an outer let to make sure we only do this once.
> +  defaultArchive = lib.importJSON ./recipes-archive-melpa.json;
> +

My gut feeling is that this change invalidates the motivation in the comment.
