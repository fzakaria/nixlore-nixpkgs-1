From: "bjackman" <bjackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Sun, 07 Dec 2025 06:18:07 +0000
Message-ID: <408168.rc2596022042@nixpkgs.nixlore.dev>
In-Reply-To: <408168.rc2595985870@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev> <408168.rc2595985870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#discussion_r2596022042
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

Ah yes thank you you are right. I only thought about the [wrapper mode](https://github.com/docopt/docopts/tree/master/docs#docoptssh-as-a-wrapper) but this will break the library mode.

This kinda just seems like an incompatiility between the "yolo everything is global" model of Bash and the principles of Nix.

I don't really like clobbering people's path when they source the script... In fact, since I first wrote this PR, I decided I also don't really like `docopts` all that much. So much so that maybe I'd rather not package `docopts.sh` at all, than package it with the "clobbers $PATH" issue... I will ponder it and get back to you!

(Google has an internal Bash library for arg parsing in the style of [Abseil](https://abseil.io/docs/python/guides/flags)/[Go](https://pkg.go.dev/flag) that I like much more. It's much much simpler. Let me know if you know of anything like this for Bash! Otherwise maybe I'll try to make an open source version...)
