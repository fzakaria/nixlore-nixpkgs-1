From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CI does not request review on some prs
Date: Sun, 02 Feb 2025 19:04:49 +0000
Message-ID: <378595.c2629515993@nixpkgs.nixlore.dev>
In-Reply-To: <378595@nixpkgs.nixlore.dev>
References: <378595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378595#issuecomment-2629515993
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also other packages like proton-ge ( [#378855](https://github.com/NixOS/nixpkgs/pull/378855) ) seem to be affected too.

This one is odd, the `maintainers.json` is empty.

> If [#376441](https://github.com/NixOS/nixpkgs/pull/376441) would have caused a ping, i would have bet, that its related to non-rebuild prs, but still idk what could be the issue.

This one is because the "Eval / Tag" job was skipped, because the "Eval / Comparison" couldn't find a successful eval run on the commit from the target branch to compare against. I really dislike the fact, that the job silently succeeds in this case...

> But also something like [#378867](https://github.com/NixOS/nixpkgs/pull/378867) seems not to have pinged.

This one seems to be a different problem: GitHub Actions didn't run at all here. GHA has a lot of random failures the last couple of weeks, sometimes CI doesn't run at all. Also a problem, but likely nothing we can do anything about and unrelated to the maintainers.

Will further look into it.
