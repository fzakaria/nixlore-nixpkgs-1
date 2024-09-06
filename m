From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: mark as broken on x86_64-darwin
Date: Fri, 06 Sep 2024 14:15:24 +0000
Message-ID: <340088.c2334160924@nixpkgs.nixlore.dev>
In-Reply-To: <340088@nixpkgs.nixlore.dev>
References: <340088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340088#issuecomment-2334160924
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On a more general note, if some package is actually and verifiably not building, is there some reason to not explicitly mark it as `broken` ?

If a package this critical is broken, we can’t just mark it broken and move on. We *have* to fix it or else drop support for the platform entirely. If `stdenv` breaks on one of the big platforms, the answer isn’t “mark it broken”, it’s “hey we need to drop everything and fix this right now”. Reverse dependencies of Nix aren’t *quite* that level of critical, but they’re still vital to basic platform support.

So, in other words, this PR basically equates to “casually drop `x86_64-darwin` support”, hence the pushback :) I don’t think you did anything wrong here but it’s not a viable path forward unless we truly exhaust every other option.

(I guess merging this package wouldn’t strictly make anything worse. The channel won’t progress if Nix won’t build, anyway. But we’d need to fix it and revert it ASAP.)
