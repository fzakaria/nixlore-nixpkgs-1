From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eval/tag: remove pull request author from reviewer list
Date: Thu, 02 Jan 2025 21:14:31 +0000
Message-ID: <370186.rc1901265087@nixpkgs.nixlore.dev>
In-Reply-To: <370186.patch.a2cf902e5767@nixpkgs.nixlore.dev>
References: <370186@nixpkgs.nixlore.dev> <370186.patch.a2cf902e5767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370186#discussion_r1901265087
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
> @@ -272,7 +272,7 @@ jobs:
>            # There appears to be no API to request reviews based on GitHub IDs
>            jq -r 'keys[]' comparison/maintainers.json \
>              | while read -r id; do gh api /user/"$id"; done \
> -            | jq -s '{ reviewers: map(.login) }' \
> +            | jq -s --arg author "${{ github.event.pull_request.user.login }}" '{ reviewers: map(.login) | map(select(. != $author)) }' \

Can be simplified:

```suggestion
            | jq -s --arg author "${{ github.event.pull_request.user.login }}" '{ reviewers: map(.login | select(. != $author)) }' \
```
