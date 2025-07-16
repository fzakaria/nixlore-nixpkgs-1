From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.*: fix Coq shims
Date: Wed, 16 Jul 2025 13:08:09 +0000
Message-ID: <425023.rc2210379143@nixpkgs.nixlore.dev>
In-Reply-To: <425023.rc2210374022@nixpkgs.nixlore.dev>
References: <425023@nixpkgs.nixlore.dev> <425023.rc2210374022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425023#discussion_r2210379143
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/bignums/default.nix b/pkgs/development/coq-modules/bignums/default.nix
> @@ -2,85 +2,56 @@
> [...]
> -          '';
> -          propagatedBuildInputs = o.propagatedBuildInputs ++ [ rp.bignums ];
> -        }
> -      )
> -  )
> +in
> +# this is just a wrapper for rocqPackages.bignums for Rocq >= 9.0
> +(coq.rocqPackages.bignums or derivation).override { inherit version; }

and does `derivation` have an override? I thought the `override` "method" was created by `callPackage` at toplevel :thinking:
