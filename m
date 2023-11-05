From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] qt5: fix cross
Date: Sun, 05 Nov 2023 00:54:57 +0000
Message-ID: <264965.c1793595939@nixpkgs.nixlore.dev>
In-Reply-To: <264965@nixpkgs.nixlore.dev>
References: <264965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264965#issuecomment-1793595939
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works; along with https://github.com/NixOS/nixpkgs/pull/264964:

- pkgsCross.aarch64-multiplatform.qt5.qutebrowser on x86_64-linux — [**Success**](https://github.com/NixOS/nixpkgs/pull/265401/checks?check_run_id=18368468301)

It causes no rebuilds:

![no-rebuilds](https://github.com/NixOS/nixpkgs/assets/54836058/3204ff5d-1171-4f11-bda1-92db473d7ad5)

There are a lot of conditionals; most can be removed, but doing so causes rebuilds, so the conditional-removals must go to staging.

I'm incredibly tired of rebasing this.

I'm merging it.

Maybe somebody will rage-revert it, maybe not.

In either case I'll stay on the branch (local if necessary) that keeps it in-tree, because it's kind of insane to use a distribution with a browser-only forge that repeatedly breaks your web browser.  If I can stop spending all my time rebasing this I might actually be able to finish getting qt6 to cross-compile after 23.11:

- https://github.com/NixOS/nixpkgs/pull/265524
- https://github.com/NixOS/nixpkgs/pull/264962
- https://github.com/NixOS/nixpkgs/pull/264961
- https://github.com/NixOS/nixpkgs/pull/264960
- https://github.com/NixOS/nixpkgs/pull/265523
- https://github.com/NixOS/nixpkgs/pull/265525
- https://github.com/NixOS/nixpkgs/pull/265528
