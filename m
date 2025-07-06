From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: add dev output
Date: Sun, 06 Jul 2025 17:38:45 +0000
Message-ID: <422969.rc2188489350@nixpkgs.nixlore.dev>
In-Reply-To: <422969.rc2188459799@nixpkgs.nixlore.dev>
References: <422969@nixpkgs.nixlore.dev> <422969.rc2188459799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422969#discussion_r2188489350
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
> @@ -641,76 +641,84 @@ let
> [...]
> +                  makeBinaryWrapper
> +                  postgresql
> +                  ;
> +              } (ps: installedExtensions ++ f' ps);
> +          };
> +        }).overrideAttrs
> +          {
> +            # buildEnv doesn't support passing `outputs`, so going via overrideAttrs.

Hmm, I haven't tested yet, but are there ways this could mess up splicing?

Like, the fix is good enouh and I done pretty much the same, but I do wonder if it'd be OK to just accept `outputs` in `buildEnv`. Like, in the end it's another derivation (that can be modified with overrideAttrs -- as done right now), so I'd argue this is OK even though it's technically a larger API surface :thinking: 

Thoughts?
