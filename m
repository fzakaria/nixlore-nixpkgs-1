From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 30 Nov 2024 04:47:46 +0000
Message-ID: <347222.c2508828769@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2508828769
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's actually quite a few reasons this definitely was not ready to be merged:
> 
> 1. The two approvals from committers have not been approvals, and have instead been [deferrals to other committers](https://github.com/NixOS/nixpkgs/pull/347222#pullrequestreview-2469113111), or a ["let's wait for upstream to stabilize."](https://github.com/NixOS/nixpkgs/pull/347222#pullrequestreview-2470357995)

This is fair enough, I would be waiting for until it's stable.

> 2. Zen Browser v1.0.1-a.22 actually rolls back to v1.0.1-a.19, which is [FF 132.0.1](https://github.com/zen-browser/desktop/tree/1.0.1-a.22?tab=readme-ov-file#%EF%B8%8F-compatibility), a version which is [not supported upstream](https://endoflife.date/firefox), and [vulnerable to multiple CVEs](https://www.mozilla.org/en-US/security/advisories/mfsa2024-63/). **We are not shipping a browser that has known vulnerabilities.** If a browser fork is this irresponsible with their release process (132.0.1 was known vulnerable when they rolled back to it, and it's not even the latest point release of 132.0), I do not feel confident in their security handling policy enough for us to package this to our users.

Currently they have to manage firefox updates manually as it could break zen browser, if firefox makes a change to the api that break zen which is using could break the entire browser.

> 3. Nobody investigated why or fixed the fact that the [closure size has 5 GiB of LLVM](https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2496976507) in it.

We need to follow up on this, as this could become issues with hydra as well as people with low storage.

> I understand that a lot of people really want to see this in Nixpkgs, but it's downright irresponsible for us to ship this to our users. I think it would be best for this to be packaged out-of-tree for now.

This is fair enough, Tho some things like the firefox version you could mention to the zen team to write a script to update it but as said before, they have to do some manual updates.
