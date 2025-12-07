From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Sun, 07 Dec 2025 05:51:22 +0000
Message-ID: <408168.rc2595985870@nixpkgs.nixlore.dev>
In-Reply-To: <408168.patch.7b1044ae414f@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.patch.7b1044ae414f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2595985870
X-GitHub-Login: dramforever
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

Hmm... it is a bit cursed. Does this really work? `docopts.sh` exports several functions like `docopt_get_raw_value` which calls `awk`. Resetting PATH at the end of the script probably breaks that, right?

I'm not sure I have a clean solution. I'd say maybe just append to the PATH only, and don't restore at the end?
