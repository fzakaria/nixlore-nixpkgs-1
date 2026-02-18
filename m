From: "bjackman" <bjackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Wed, 18 Feb 2026 11:04:02 +0000
Message-ID: <408168.rc2821709796@nixpkgs.nixlore.dev>
In-Reply-To: <408168.rc2595985870@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.rc2595985870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2821709796
X-GitHub-Login: bjackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docopts/package.nix b/pkgs/by-name/do/docopts/package.nix
> @@ -23,6 +24,39 @@ buildGoModule rec {
> [...]
> +        print "__NIX_OLD_PATH=\"$PATH\""
> +        print "PATH=\"${path}:$PATH\""
> +        inserted = 1
> +      }
> +      { print }' docopts.sh
> +      # Now, since this will be sourced by the user and we don't want to clobber
> +      # PATH in their scripts, add a line at the end to restore the old PATH.
> +      echo 'PATH="$__NIX_OLD_PPATH"' >> docopts.sh

I think that's the clean solution in principle but I don't think there's a clean way to implement it? I think the options would be:

- Maintain `.patch` files that modify the source code precisely. Maybe not that bad in practice since I doubt docopts changes very often?

- Find some way to parse Bash and edit references to these strings that appear in appropriate contexts? I'm not sure this is actually possible in theory though. As in, parsing Bash is probably undecideable. I guess there must be ways to "mostly parse" bash though (since shellcheck does work pretty well) so again maybe in practice it's workable.

- Just replace instances of those words throughout the file and hope this doesn't make a mess?
