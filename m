From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Sun, 02 Jun 2024 20:47:11 +0000
Message-ID: <316668.rc1623650222@nixpkgs.nixlore.dev>
In-Reply-To: <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.patch.7c8a4efb688b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1623650222
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -254,6 +254,64 @@ let
> [...]
> +  #
> +  # Produce derivation.name attribute for a given repository URL/path/name and (optionally) its revision/version tag.
> +  #
> +  # This is used by fetch(zip|git|FromGitHub|hg|svn|etc) to generate discoverable
> +  # /nix/store paths.
> +  #
> +  # This uses a different implementation depending on the `pretty` argument:
> +  #  false  -> name everything as "source"

To be honest I do not like dual-type attributes. This is a serious footgun in a duck-typed language.

And let's remember Nix is not stellar on the error report department:
https://discourse.nixos.org/t/rant-finding-errors-in-module-configs-after-incompatible-upgrades-is-dreadful/46375

Either is everything a string, say ` format ?  "short", "medium", "long"` or we stick to only two options (and then we can use a Boolean).
