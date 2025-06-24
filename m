From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] workflows/labels: manage stale & merge conflict labels
Date: Tue, 24 Jun 2025 17:51:18 +0000
Message-ID: <419481.rc2164584033@nixpkgs.nixlore.dev>
In-Reply-To: <419481.rc2164200690@nixpkgs.nixlore.dev>
References: <419481@nixpkgs.nixlore.dev> <419481.rc2164200690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419481#discussion_r2164584033
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
> @@ -215,11 +215,28 @@ jobs:
> [...]
> +                      ...context.repo,
> +                      issue_number,
> +                      per_page: 100
> +                    }
> +                  ))
> +                  // We also ignore base_ref_force_pushed, which will not happen in nixpkgs, but
> +                  // is very useful for testing in forks.
> +                  .findLast(({ event }) => !['labeled', 'unlabeled', 'base_ref_force_pushed'].includes(event))

> it has `committer.date`, that should work (and matches the date displayed in the UI).

Worth noting that the committer date _can_ be spoofed (e.g. using `GIT_COMMITTER_DATE`). It also doesn't line up perfectly with push date; e.g. you could commit today and push tomorrow.

However in practice these are non-issues, so using it SGTM.
