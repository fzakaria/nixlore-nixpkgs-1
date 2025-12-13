From: "kimburgess" <kimburgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter-grammars: refactor grammar sources
Date: Sat, 13 Dec 2025 13:21:02 +0000
Message-ID: <408414.rc2616304176@nixpkgs.nixlore.dev>
In-Reply-To: <408414.rc2460725109@nixpkgs.nixlore.dev>
References: <408414@nixpkgs.nixlore.dev> <408414.rc2460725109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408414#discussion_r2616304176
X-GitHub-Login: kimburgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
> @@ -1,125 +1,81 @@
> [...]
> +  language: attrs:
> +  lib.nameValuePair "tree-sitter-${language}" (
> +    {
> +      # Default to the source attr name as the language
> +      inherit language;
> +
> +      # Insert auto-update support
> +      passthru = { inherit updateScript; };

Rather than requiring overrides on a per grammar basis, I've reworked the default update script a little to accomodate the different conventions in place. Details in [a9d7869](https://github.com/NixOS/nixpkgs/pull/408414/commits/a9d7869b17cbf468dcc022e0243f26600f06f511).

`passthru.updateScript` can of course still be manually specified when and where required, but this hopefully accommodates most cases to keep `grammar-sources.nix` lightweight.

From running locally, this seems to work well for all current grammars with the exception of:
- `glimmer` which has an additional suffix on their latest release
- `http` which only tags as `v3.0` rather than `v3.0.0`

There also appears to be an odd behaviour when updating all via `maintainers/scripts/update.nix`: bqn, elixir, kotlin and a few others get a `v0.8` inserted in the version but I can't see why. Targeting them for individual update doesn't cause this which makes me think it may be external to anything here.
