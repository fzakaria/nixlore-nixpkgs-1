From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/eval: Request reviews from changed package maintainers
Date: Sat, 04 Jan 2025 21:38:38 +0000
Message-ID: <366046.rc1903156581@nixpkgs.nixlore.dev>
In-Reply-To: <366046.rc1893976075@nixpkgs.nixlore.dev>
References: <366046@nixpkgs.nixlore.dev> <366046.rc1893976075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366046#discussion_r1903156581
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

So, we have now implemented requesting reviewers 1-by-1 to work around failures for some of them.

See #370749 for a run with that. Clearly the limit seems to apply for a single API request - and going 1-by-1 requested reviews from 30 reviewers there.

ofborg had limited itself to 10 per run manually. We'll need to do something about this as well.
