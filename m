From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 05 Jun 2024 13:06:25 +0000
Message-ID: <316668.rc1627726692@nixpkgs.nixlore.dev>
In-Reply-To: <316668.rc1623650222@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.rc1623650222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1627726692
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

Hum, less bad. 

Nonetheless, semantically it is a clear case for an enumeration with three possible states, instead of a weird Boolean-plus-an-extra.
