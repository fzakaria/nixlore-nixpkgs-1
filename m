From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] maintainers/scripts/activity: review management tool
Date: Sun, 15 Sep 2024 22:19:22 +0000
Message-ID: <340663.c2351811711@nixpkgs.nixlore.dev>
In-Reply-To: <340663@nixpkgs.nixlore.dev>
References: <340663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340663#issuecomment-2351811711
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I would like to see this script run for all maintainers in `all-maintainers.nix` list

Something like this should already get you most of the way there right now:

```sh
(set -euo pipefail; ./activity.bb maintainer names | jq -r ".[]" | while read NAME; do ./activity.bb gh latest-issue-comment-for "$NAME"; done | jq -n '[inputs]')
```

It's not as efficient with credits as it could be (no batching), but it should already sufficient to run tests.

> everyone that didn't contribute for the last 6 months

Which of the three implemented methods (`latest-issue-comment-for`, `latest-contributions-for`, `search-for`), or combination thereof, would you base the activity determination on?

Do you see any other possibility for detecting activity, that I may have missed?
