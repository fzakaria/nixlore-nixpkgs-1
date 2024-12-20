From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Fri, 20 Dec 2024 14:01:38 +0000
Message-ID: <366046.rc1893976075@nixpkgs.nixlore.dev>
In-Reply-To: <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.patch.b844cba4e6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1893976075
X-GitHub-Login: FliegendeWurst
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

```suggestion
          jq -r 'keys[]' comparison/maintainers.json \
            | head -n15 \
            | while read -r id; do gh api /user/"$id"; done \
            | jq -s '{ reviewers: map(.login) }' \
            > reviewers.json
```
GitHub apps are limited to 15 reviewer requests anyway, and this way treewide changes are handled better. Adding a `head -n15` here should work, but I did not test.
