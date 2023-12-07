From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Update site.tmac to conceal glyph usage errors
Date: Thu, 07 Dec 2023 02:27:03 +0000
Message-ID: <272490.c1844108696@nixpkgs.nixlore.dev>
In-Reply-To: <272490@nixpkgs.nixlore.dev>
References: <272490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272490#issuecomment-1844108696
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why are we not fetching that file?

_Update:_ oh sorry the comment from afh only appeared to me after I have replied to Sandro. Please look at afh's answer.

The file is not directly available from upstream, and @afh has chosen to implement it slightly differently from the patch in arch or debian, presumably for backward compatibility?

If we choose to track a distro, I would suggest following **debian**.

Reason: when it comes to the `groff` package, I think debian lives closer to the upstream; the patch [appeared shortly after](https://salsa.debian.org/debian/groff/-/commit/89ad8fe99f68c8cb3bad000dbc92d18a9719aa17) groff v1.23 release prior to any bug report, so they very much know what's happening ahead of time. They added more tweaks afterward, and the final patch is available [on the master branch](https://salsa.debian.org/debian/groff/-/blob/master/debian/mandoc.local).

For use in nixpkgs we can fetch this [raw file pin to the latest commit](https://salsa.debian.org/debian/groff/-/raw/d5394c68d70e6c5199b01d2522e094c8fd52e64e/debian/mandoc.local). Anyhow, to fetch or not to fetch, I'm okay with either!
