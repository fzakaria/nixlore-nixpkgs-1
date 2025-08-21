From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: drop d-xo
Date: Thu, 21 Aug 2025 13:30:45 +0000
Message-ID: <424419.rc2291075304@nixpkgs.nixlore.dev>
In-Reply-To: <424419.rc2291035801@nixpkgs.nixlore.dev>
References: <424419@nixpkgs.nixlore.dev> <424419.rc2291035801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424419#discussion_r2291075304
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hs/hsd/package.nix b/pkgs/by-name/hs/hsd/package.nix
> @@ -40,6 +40,5 @@ buildNpmPackage rec {
>      description = "Implementation of the Handshake protocol";
>      homepage = "https://github.com/handshake-org/hsd";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ d-xo ];

tdlr; I think we should prefer `maintainers = [ ];` or `maintainers = with lib.maintainers; [ ];` over not having one.

I think it was this thread https://github.com/NixOS/nixpkgs/issues/331085 but there was no proper conclusion.

I feel like leaving it as an empty list can help people realise when doing package bumps or updates that the maintainer list is empty and they can choose to become one.

Whereas removing the entire line will make it hard to notice that it is an unmaintained package, like for eg. for many packages the `platforms` attribute is missing which is not a great place to be. (whenever I want to submit a nixpkgs-review result for single package update prs I search for `platforms` in the package derivation to no avail)
