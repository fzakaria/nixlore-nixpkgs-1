From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dokieli: refactor & 0-unstable-2024-12-12 -> 0-unstable-2025-07-06
Date: Mon, 25 Aug 2025 00:32:39 +0000
Message-ID: <423113.rc2296875673@nixpkgs.nixlore.dev>
In-Reply-To: <423113.patch.bb05c144ae93@nixpkgs.nixlore.dev>
References: <423113@nixpkgs.nixlore.dev> <423113.patch.bb05c144ae93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423113#discussion_r2296875673
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dokieli/package.nix b/pkgs/by-name/do/dokieli/package.nix
> @@ -1,69 +1,68 @@
> [...]
> -        ])
> -      }   \
> -      --add-flags serve                                      \
> -      --chdir $out/deps/dokieli
> -  '';
> +  postFixup =
> +    let
> +      serve = lib.getExe' nodePackages.serve "serve";

`nodePackages` is deprecated: https://github.com/NixOS/nixpkgs/issues/229475
Please repackage serve if you want to keep using it.
