From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Sat, 21 Dec 2024 11:54:10 +0000
Message-ID: <366046.rc1894610992@nixpkgs.nixlore.dev>
In-Reply-To: <366046.rc1893976075@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.rc1893976075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1894610992
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -251,6 +266,20 @@ jobs:
> [...]
>            done < <(comm -13 before after)
> +
> +          # maintainers.json contains GitHub IDs. Look up handles to request reviews from.
> +          # There appears to be no API to request reviews based on GitHub IDs
> +          jq -r 'keys[]' comparison/maintainers.json \
> +            | while read -r id; do gh api /user/"$id"; done \
> +            | jq -s '{ reviewers: map(.login) }' \
> +            > reviewers.json

I see two other options to handle treewides / PRs with more than 15 reviewers:
- Don't request reviewers in this case.
- Instead of requesting review, post a comment with **all** maintainers mentioned for this case.

I actually prefer the first option: When you make a treewide change and you get some random 15 reviewers, chances are high that those reviewers:
- are not responding anyway
- don't have much to say about that treewide change

So why notify many random people?

(Note that for a treewide, we very likely have already requested reviews from a bunch of people via OWNERS!)

For treewide changes it makes much more sense to pick your reviewers individually, specifically for that change.
