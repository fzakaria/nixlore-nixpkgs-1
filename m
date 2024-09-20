From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Playwright: browser improvements, update
Date: Fri, 20 Sep 2024 10:55:58 +0000
Message-ID: <298944.c2363443666@nixpkgs.nixlore.dev>
In-Reply-To: <298944@nixpkgs.nixlore.dev>
References: <298944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298944#issuecomment-2363443666
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied review suggestions; hope this is finally good to merge 🙏 😉 

---
short rant about late-stage style reviews and workflows here:


I really long for a future where we either have a linter (in CI and locally) for things like sha256->hash when its deemed important enough.
And/or a platform which makes it easier to review rebased commits efficiently. The problem with such reviews late in the cycle is that it technically invalidates prior reviews (and produces additional overhead for a pull, fix, rebase, push cycle compared to a linter).

I also believe we could have done those changes in the next PR (pure macOS browsers are planned and I am interested in browsers built from source, but let's see how long my energy lasts for this 😅 )

---

the innocent change from sha256 -> hash caused:
* ofborg failing to eval because i forgot to update the hashes
* me running update.sh to check if it works for the full pipeline
* seeing no git diff
* discovering that nix-prefetch-url seemingly doesn't support a format fitting `hash`
* rewriting it to use update.sh `nix store prefetch-file --json --hash-type sha256 --unpack "$1" | jq -r .hash
* waiting for the downloads 
* rebasing to squash the commits

and all that for no functional difference while there's about 56k instances of `sha256` usage 
in master according to rg. :confused:
