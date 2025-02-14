From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.{textual,textual-dev}: fix build, python312Packages.textual-serve: init at 1.1.1
Date: Fri, 14 Feb 2025 00:45:22 +0000
Message-ID: <381030.c2658009428@nixpkgs.nixlore.dev>
In-Reply-To: <381030@nixpkgs.nixlore.dev>
References: <381030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381030#issuecomment-2658009428
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for addressing this issue @gepbird! I opened #381825 without knowing about this PR. Would you be fine if we merged mine? Otherwise, my feedback for this PR would consist in the diff between our approaches. If you prefer, we can iterate on this one, tell me works out best for you :)

@GaetanLepage Totally fine if we go with yours, I see it has some more refactors and it's following a more standard style. I'll try to review it soon :)

Also I usually search for just `textual in:title` in the issues tab (removing the default `state:open` and `is:issues`, so I see both issues and PRs on the same page) to check if there was any progress on the problem I'm trying to solve. 



> Just wanted to ask what was failing before exactly?

@YanniPapandreou There was a big python update recently (https://github.com/NixOS/nixpkgs/pull/375144) that introduced a lot of breakages. That was merged to staging and that was merged to master in https://github.com/NixOS/nixpkgs/pull/377253 at Feb 6 and a few days later propagated to nixos-unstable. Specifically updating `pytest-asyncio` (https://github.com/NixOS/nixpkgs/commit/e7e5cb87912505e13a5aa0125ca13267d7ffeaa3) broke textual, upstream issue is at https://github.com/Textualize/textual/issues/5511.
