From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/public-inbox: enable and test confinement
Date: Sun, 29 Dec 2024 01:14:36 +0000
Message-ID: <311181.rc1899044822@nixpkgs.nixlore.dev>
In-Reply-To: <311181.rc1896676591@nixpkgs.nixlore.dev>
References: <311181@nixpkgs.nixlore.dev> <311181.rc1896676591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311181#discussion_r1899044822
X-GitHub-Login: ju1m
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

Cloning `gitolite-admin.git` and pushing configurations through SSH is the normal way to control Gitolite, that's [why a pubkey is required](https://github.com/NixOS/nixpkgs/blob/309e8a5e50b782930986a23f41bc91186cac38c6/nixos/modules/services/misc/gitolite.nix#L245) (well, unless `repositories` already exists, but I think it's better to not rely on the internals of the module, and IMHO it's simpler to use SSH).
