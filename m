From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 18:17:25 +0000
Message-ID: <406825.rc2091738325@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091738325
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

> > Also, the JSON file will **not** contain any references to the pinned tools, no matter how big the drift is.
> 
> Yes it will. See above -- right now, the drift is small enough that it does contain the entire stdenv/Nix/jq/etc.

If that was true, why did #406909 not show any rebuilds? If the tooling was in the outpaths, and the tooling changes, there must be rebuilds, because it compares against the base branch, before the update of the pin.

(note that the eval workflow checks out the *merge commit* and runs eval from that, so it runs with the new pin in the PR, but with the old pin on the base branch)

What am I missing?
