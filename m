From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/public-inbox: enable and test confinement
Date: Tue, 24 Dec 2024 11:37:51 +0000
Message-ID: <311181.rc1896676591@nixpkgs.nixlore.dev>
In-Reply-To: <311181.patch.c8e9061e1728@nixpkgs.nixlore.dev>
References: <311181@nixpkgs.nixlore.dev> <311181.patch.c8e9061e1728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311181#discussion_r1896676591
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/public-inbox.nix b/nixos/tests/public-inbox.nix
> @@ -189,12 +200,37 @@ import ./make-test-python.nix (
> [...]
> +                pkgs.writeText "gitolite-admin-conf-snippet" (
> +                  lib.concatMapStringsSep "\n" (repositoryName: ''
> +                    repo ${repositoryName}
> +                      RW+ = @all
> +                  '') gitoliteRepositories
> +                )
> +              }",
> +              "(cd gitolite-admin && git add . && git commit -m 'Add repositories' && git push)",

Why is this being done over SSH on the same machine?
