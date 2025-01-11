From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: no maintainer reviews in draft mode
Date: Sat, 11 Jan 2025 21:06:39 +0000
Message-ID: <372479.c2585413219@nixpkgs.nixlore.dev>
In-Reply-To: <372479@nixpkgs.nixlore.dev>
References: <372479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372479#issuecomment-2585413219
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, summarizing. There are two opinions on the matter of whether to ping or not to ping while in draft. When not pinging, those who want reviews while in draft, can always request them, but not the other way around.

Why would someone not want reviews while in draft? Because they'd like to see CI proceed. The underlying problem here is: We can't easily run CI locally to confirm that everything is green before pushing.

Thus, I propose:
- Keep the "no pings in draft mode" for now and do it consistently for code owners and maintainers. As proposed in this PR.
- Work towards running the CI jobs locally with a single command. If I could do a `nix-build ci` locally, which would result in all checks that are run in CI as well... then I might don't need draft for that anymore.
