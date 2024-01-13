From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonarr: 3.0.10.1567 -> 4.0.0.748
Date: Sat, 13 Jan 2024 13:46:57 +0000
Message-ID: <278050.c1890463387@nixpkgs.nixlore.dev>
In-Reply-To: <278050@nixpkgs.nixlore.dev>
References: <278050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278050#issuecomment-1890463387
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In general, as long as the change is [acceptable for releases (as in CONTRIBUTING.md)](https://github.com/NixOS/nixpkgs/blob/23.11/CONTRIBUTING.md#changes-acceptable-for-releases), tagging the PR with [backport release-YY.MM label](https://github.com/NixOS/nixpkgs/labels?q=backport) is enough, and the bot then creates backport PR (that is merged separately). In this case, adding `sonarr_4` package while keeping v3 as `sonarr` (and potentially `sonarr_3`) wouldn’t be a breaking change.

This would be the first time such a process has been used for either `sonarr` or its sibling `radarr`, and I worry that we're overcomplicating things by suggesting it tbh. End-user functionality and config for this release are more or less unchanged, so it probably qualifies for release _broadly_ as there are no intentional breaking changes.

The only reason folks are suggesting the `_3` -> `_4` process is the report of broken automatic config migrations, but this is not something that end users can really predict or adjust for, and it apparently only affected a small minority of people with very old configs that had been incrementally upgraded over multiple versions.

If the latter is sufficient to be considered a breaking change, and the release note isn't enough, I would personally suggest we not backport this rather than do the `_3` -> `_4` dance, as the existing release version still works fine despite being a year out of date.
