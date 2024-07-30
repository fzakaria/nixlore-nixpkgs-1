From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.melpaPackages: Refactor internal melpaDerivation fetcher invocation
Date: Tue, 30 Jul 2024 04:41:24 +0000
Message-ID: <330993.rc1696290733@nixpkgs.nixlore.dev>
In-Reply-To: <330993.rc1696262424@nixpkgs.nixlore.dev>
References: <330993@nixpkgs.nixlore.dev> <330993.rc1696262424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330993#discussion_r1696290733
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix b/pkgs/applications/editors/emacs/elisp-packages/libgenerated.nix
> @@ -10,9 +13,13 @@ let
> [...]
> +      let
> +        m = matchForgeRepo repo;
> +      in
> +      assert m != null;
>        fetchFromGitHub {
> -        owner = lib.head (lib.splitString "/" repo);
> -        repo = lib.head (lib.tail (lib.splitString "/" repo));
> +        owner = elemAt m 0;

That's more function calls for no added readability.
