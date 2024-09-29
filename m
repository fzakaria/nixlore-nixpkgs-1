From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Bump elmPackages
Date: Sun, 29 Sep 2024 11:26:27 +0000
Message-ID: <344866.rc1780020453@nixpkgs.nixlore.dev>
In-Reply-To: <344866.rc1779477304@nixpkgs.nixlore.dev>
References: <344866@nixpkgs.nixlore.dev> <344866.rc1779477304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344866#discussion_r1780020453
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/packages/node/default.nix b/pkgs/development/compilers/elm/packages/node/default.nix
> @@ -6,6 +6,20 @@ let
> [...]
> +            repo = "esbuild";
> +            rev = "v${version}";
> +            hash = "sha256-h/Vqwax4B4nehRP9TaYbdixAZdb1hx373dNxNHvDrtY=";
> +          };
> +          vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
> +        });
> +      }
> +    );

uh that will be a bit painful to maintain. Maybe it would make sense to port these away from node2nix to `buildNpmPackage` right away to prevent potential regression with future bulk updates.
