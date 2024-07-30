From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.melpaPackages: Refactor internal melpaDerivation fetcher invocation
Date: Tue, 30 Jul 2024 04:40:40 +0000
Message-ID: <330993.rc1696289990@nixpkgs.nixlore.dev>
In-Reply-To: <330993.rc1696260807@nixpkgs.nixlore.dev>
References: <330993@nixpkgs.nixlore.dev> <330993.rc1696260807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330993#discussion_r1696289990
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
> @@ -1,6 +1,9 @@
>  lib: self:
>  
>  let
> +  inherit (lib) elemAt;

I'd rather refactor the rest of them to use the `inherit` style.
It's both more readable and more performant.|

For now I'll leave it as-is.
