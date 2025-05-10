From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy: drop
Date: Sat, 10 May 2025 07:10:36 +0000
Message-ID: <405703.c2868568968@nixpkgs.nixlore.dev>
In-Reply-To: <405703@nixpkgs.nixlore.dev>
References: <405703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405703#issuecomment-2868568968
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fyi, half of the workflow was copied from the old check-nix-format workflow, which only ran on new and changed files

Yes, I know - and I'm very happy that the check-nix-format workflow is now much simpler.

> The problem is that treefmt can only check the state for a single Nixpkgs, it can't do ratchet checks that require a comparison to a previous version (which is needed for checks like deprecating certain uses of `with`, which have many current usages that would violate it, and probably a bunch in the PR pipeline that would break green CI again if merged).

I thought about this already, especially in terms of "how to reproduce CI locally". I wanted to experiment with basically a huge exclusion list, where known-offenders to a certain tool would be automatically managed. This exclusion list would be passed to treefmt, so that the tool in question isn't even run on those files.

Then, it just becomes a question of having a tool that updates that exclusion list automatically over time. Every now and then, remove all the files that are now passing from the list.

This should work much better locally, rather than trying to replicate merge-commits / diffs / target branches etc.
