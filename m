From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking package regressions with electron 25
Date: Thu, 28 Dec 2023 17:38:53 +0000
Message-ID: <265125.c1871371089@nixpkgs.nixlore.dev>
In-Reply-To: <265125@nixpkgs.nixlore.dev>
References: <265125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265125#issuecomment-1871371089
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the Electron 25 crashes that affected VSCode, I posted this elsewhere:
> I'm increasingly confident Electron 27 (used by VSCode Insiders) fixed the crashes *I* was observing, and I was even able to use my reproducer automation (KWin Window Rules to force maximization states without manually interacting with an app) to make stable VSCode (on Electron 25) not crash.
>
> For both versions of VSCode I was able to get working again, I can confirm fractional scaling support (crisp pixel-perfect font rendering only when a window is fully contained within one monitor, that becomes slightly fuzzy while transiting between monitors).
And I also tested closing/opening windows, and all of that with `window.titleBarStyle` set to both `"native"` and `"custom"` (I normally use `"custom"` but for my crashes I never saw it make a difference).
>
> I wrote up all the details in a much longer comment on the Electron issue: https://github.com/electron/electron/issues/39449#issuecomment-1871357712

Given the workaround works for both crashy apps I use stuck on Electron 25 (VSCode and Obsidian), and Electron 27 fixes those crashes for me (I think Element Desktop also had this problem before it was bumped to Electron 27), the only fix is probably to expedite migrating all Electron apps to at least 27.
