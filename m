From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Thu, 15 May 2025 18:23:53 +0000
Message-ID: <406825.rc2091747518@nixpkgs.nixlore.dev>
In-Reply-To: <406825.rc2090371630@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev> <406825.rc2090371630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#discussion_r2091747518
X-GitHub-Login: winterqt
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

> If that was true, why did https://github.com/NixOS/nixpkgs/pull/406909 not show any rebuilds? If the tooling was in the outpaths, and the tooling changes, there must be rebuilds, because it compares against the base branch, before the update of the pin.

Because the thing that rebuilds are being compared against is *the target branch*, which indeed had 0 rebuilds.

Let's use that as an example:
1. I opened that PR against `master`, to update the pinned Nixpkgs.
2. That PR changed the Nixpkgs we use in CI to be only a few days behind `master`, so the Nix & co from the target branch were now what we were using to eval.
3. However, it did not touch Nixpkgs itself -- there were still **zero rebuilds** compared to the target branch, the *only thing* that changed was the Nix we use to eval said Nixpkgs. But since the Nix in the Nixpkgs we're evaling is now the same as the Nix we're using to eval, the eval output's closure *contains the Nix that we're using to eval*.

Does that make sense? 😅
