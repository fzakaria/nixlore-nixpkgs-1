From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking package regressions with electron 25
Date: Fri, 17 Nov 2023 06:09:58 +0000
Message-ID: <265125.c1815799184@nixpkgs.nixlore.dev>
In-Reply-To: <265125@nixpkgs.nixlore.dev>
References: <265125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265125#issuecomment-1815799184
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect Electron 25 is largely broken on Wayland w/ fractional scaling, but I'm not 100% sure on the factors.
I first started seeing issues with VSCode:
- https://github.com/NixOS/nixpkgs/issues/237978

When I last checked I couldn't find any relevant Chrome or Electron bug reports, and I've been working around it by both disabling Wayland (`env WAYLAND_DISPLAY= ...`)and passing `--disable-gpu`, for both Obsidian and VSCode.

I don't use other Electron apps, and with bugs like this I'm avoiding them even more.

Maybe if I get weird XWayland (e.g. performance) problems, or text quality, I might try harder to repro with e.g. vscodium (which should allow debugging into Electron/Chromium code, instead of getting useless backtraces).
(it is a bit odd though, that I couldn't reproduce with VSCode on a fresh profile - supposedly it requires multiple windows/actually opening some projects - but Obsidian's single window did cause crashes right away).
