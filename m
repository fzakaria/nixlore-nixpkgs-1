From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 14:37:07 +0000
Message-ID: <406825.rc2091345204@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091345204
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -58,11 +58,13 @@ jobs:
>              --arg chunkSize 10000
>            # If it uses too much memory, slightly decrease chunkSize
>  
> +          nix-store --export "$(readlink result)" | gzip -n -9 > eval.nar.gz
> +

tbh, I don't see the advantage, yet. We passed .json files around before, now we pass a .nar.gz file around. But we still pass files around!

And the .json file is easier to look at manually, so it's easier to follow the flow when debugging / trying to understand the eval action.

Also, the new approach comes with it's own challenges, see the IFD stuff at the end etc.

To me, it seems like this increases the complexity. And I don't see the benefit, yet. It's probably in the "what would this look like if we kept using .json files?" - which you might have already tried and seen. But I didn't, so for me it's hard to justify it.
