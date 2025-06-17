From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Feat/build deno package
Date: Tue, 17 Jun 2025 06:42:22 +0000
Message-ID: <407434.c2979133509@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434#issuecomment-2979133509
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki Generally we prefer to ask contributors to squash commits as appropriate before merging, since we [prefer to use merge commits for PRs over squashes and rebases](https://github.com/NixOS/nixpkgs/blob/0f843fffeb9f19450ea94fd023a697071c8fd39b/CONTRIBUTING.md#writing-good-commit-messages). In this case, the PR wouldn’t be suitable as a single commit, so it must not be squash merged and the usual thing is to ask the contributor to fix up the history. As a committer you can usually force‐push to PR branches (though contributors can opt to disable this), but generally we tend to ask people to do it themselves instead (it’s better for a contributor to do it themselves if use commit signing, and it will help them with future contributions).

> * Deno's internal logic for managing packages and their cache is not officially documented and not meant to be used as a stable api. So file formats and directory structures that this solution assumes can keep changing without notice. This means this solution will occasionally need fixing, when `pkgs.deno` is bumped and breaking changes were introduced by deno upstream.

Does this mean that the resulting FOD hashes could depend on upstream behaviour that is not guaranteed to be reproducible?

FOD hashes breaking because of upstream changes are hard to detect and can lead to mass breakage in and out of the tree. This is why we switched to @TomaSajt’s [deterministic Cargo fetcher](https://github.com/NixOS/nixpkgs/pull/349360) (merged a few months before a Rust update broke all our existing FOD hashes) and merged @yuyuyureka’s [`fetchYarnBerryDeps`](https://github.com/NixOS/nixpkgs/pull/399404) rather than [using Yarn directly](https://github.com/NixOS/nixpkgs/pull/355053).

If this is just about the implementation and the FODs themselves should be easy to keep reproducible (i.e., containing only the minimum externally‐fetched data in the simplest format possible, with any complex logic that might change handled in non‐FOD builders) then no worries! I couldn’t tell from skimming the diff.
