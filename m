From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib, treewide: introduce `repoRevToName` and use it to cleanup most `fetch*` functions
Date: Wed, 05 Jun 2024 11:38:40 +0000
Message-ID: <316668.rc1627587569@nixpkgs.nixlore.dev>
In-Reply-To: <316668.rc1623650222@nixpkgs.nixlore.dev>
References: <316668@nixpkgs.nixlore.dev> <316668.rc1623650222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316668#discussion_r1627587569
X-GitHub-Login: oxij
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

But it is not checked by Nix but by the `config.nix` and NixOS typing infra, and the errors it generates are pretty nice, e.g. with `nameSourcesPrettily = "error"`:

```
$ nix-instantiate ./default.nix -A xlife
error: A definition for option `nameSourcesPrettily' is not of type `boolean or value "full" (singular enum)'. Definition values:
- In `nixpkgs.config': "error"
(use '--show-trace' to show detailed location information)
```
