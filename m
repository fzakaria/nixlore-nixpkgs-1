From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq crash when copying blocks
Date: Sun, 21 Jan 2024 15:01:34 +0000
Message-ID: <282430.c1902663899@nixpkgs.nixlore.dev>
In-Reply-To: <282430@nixpkgs.nixlore.dev>
References: <282430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282430#issuecomment-1902663899
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Their 0.10.5 release uses electron 27.1.3.
Our [electron_27](https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=electron) in master is 27.2.2.

I tested with our electron_27-bin (27.0.0) and can't reproduce the issue.
So the issue seem to be in (our) electron 27.2.2.

Upstream has 27.2.4 available, but the changelog does not list a fix for such an issue. Downgrading electron seem not reasonable. The program is usable, just don't copy blocks.

@yu-re-ka can you ping me here when you have updated electron_27 next time, so i can retest this issue?
Electron [27.2.3](https://github.com/electron/electron/releases/tag/v27.2.3) and [27.2.4](https://github.com/electron/electron/releases/tag/v27.2.4) are identical for some reason. They fix 2 CVEs.
