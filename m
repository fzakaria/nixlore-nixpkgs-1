From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Tue, 17 Feb 2026 08:36:06 +0000
Message-ID: <408168.rc2815624383@nixpkgs.nixlore.dev>
In-Reply-To: <408168.rc2595985870@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.rc2595985870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2815624383
X-GitHub-Login: con-f-use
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

The clean solution would be to patch every usage of `awk` and `docpots` with the absolute path, no?
