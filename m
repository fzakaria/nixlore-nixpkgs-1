From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-nixf-tidy: drop
Date: Fri, 09 May 2025 21:21:18 +0000
Message-ID: <405703.r2829699014@nixpkgs.nixlore.dev>
In-Reply-To: <405703@nixpkgs.nixlore.dev>
References: <405703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405703#pullrequestreview-2829699014
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Fyi, half of the workflow was copied from the old check-nix-format workflow, which only ran on new and changed files: https://github.com/NixOS/nixpkgs/commit/927521a6ace142da9f96ec7e87035a604fba818e#diff-7f4e8a2e5a5cf89ec028d71239b9ac828cd474ac1d649764ce875d7e365c28f2

> Chances are high, that once a good CLI tool is available, the workflow would be implemented entirely different: We could easily run it via treefmt as well, so that we get the same results locally as in CI.

The problem is that treefmt can only check the state for a single Nixpkgs, it can't do ratchet checks that require a comparison to a previous version (which is needed for checks like deprecating certain uses of `with`, which have many current usages that would violate it, and probably a bunch in the PR pipeline that would break green CI again if merged).

But I'm fine with removing this workflow for now, it can always be re-added later.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
