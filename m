From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Wed, 18 Feb 2026 22:10:53 +0000
Message-ID: <408168.rc2824703655@nixpkgs.nixlore.dev>
In-Reply-To: <408168.rc2595985870@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.rc2595985870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2824703655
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

Honestly, the last one along with a smoke test is probably the most practical, though I suggested and could still live with the cleaner variants that are the patch or parsing (the latter will likely involve [resholve](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/misc/resholve/README.md) which is python 2 because of the [oil parser](nixpkgs/issues/479927)). We don't need to be more papal than the pope here, so anything is fine I think.
