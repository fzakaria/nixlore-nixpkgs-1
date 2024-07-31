From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] emacs: teach elisp builders the finalAttrs pattern
Date: Wed, 31 Jul 2024 17:24:17 +0000
Message-ID: <330589.rc1698860589@nixpkgs.nixlore.dev>
In-Reply-To: <330589.rc1697973941@nixpkgs.nixlore.dev>
References: <330589@nixpkgs.nixlore.dev> <330589.rc1697973941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330589#discussion_r1698860589
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/melpa.nix b/pkgs/applications/editors/emacs/build-support/melpa.nix
> @@ -62,17 +64,17 @@ in
> [...]
>  , ...
>  }@args:
>  
> -genericBuild ({
> +{
>  
>    elpa2nix = ./elpa2nix.el;
>    melpa2nix = ./melpa2nix.el;

Implementation details should be enclosed in `let-in` blocks.
From the moment they are elements of an input set, they effectively become parameters that can be modified and overridden by the user.

Given that we do not like to break custom third-party overlays (at least not without some notification) and these overlays are arbitrary code, I tend to the idea of respecting them.
