From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Fri, 20 Dec 2024 16:01:28 +0000
Message-ID: <366046.rc1894110803@nixpkgs.nixlore.dev>
In-Reply-To: <366046.rc1893976075@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.rc1893976075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1894110803
X-GitHub-Login: Mic92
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

Sounds like a good idea. Should be the list sorted, so it's always the same 15 reviewers?
