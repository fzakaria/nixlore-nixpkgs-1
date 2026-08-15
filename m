From: "Eliote" <Eliote@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE applications are slow in Plasma
Date: Sat, 15 Aug 2026 15:19:53 +0000
Message-ID: <363068.c5302876838@nixpkgs.nixlore.dev>
In-Reply-To: <363068@nixpkgs.nixlore.dev>
References: <363068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363068#issuecomment-5302876838
X-GitHub-Login: Eliote
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been hitting this and it's been pretty frustrating, having more than a second delay opening / closing the KDE menu or anything from the systray during which cpu sits pegged at 100%, and I didn't particularly like the idea of rebuilding plasma on every update with the workaround from [#126590 (comment)](https://github.com/NixOS/nixpkgs/issues/126590#issuecomment-3694376547).
> 
> One thing I noticed is that at least in the problem cases I was feeling, the failures were looking for a theme's `translucent/colors` hundreds of thousands of times, greatly exacerbated by 83 entries in `XDG_DATA_DIRS`.
> 
> I figured a dumb but effective solution might just be to make sure it finds something the first place it looks:
> 
> ```
> mkdir -p ~/.local/share/plasma/desktoptheme/default/translucent
> touch ~/.local/share/plasma/desktoptheme/default/translucent/colors
> ```
> 
> Now opening and closing the kde menu is perceptually instant rather than taking more than a second, and `strace`ing I see a total of about 250 calls to `statx` instead of the ~250,000 I was seeing previously.
> 
> On my system, running `kcalc` now in power-saver mode takes about half a second (eyeballing it), and in performance mode seems pretty much instant; the existence or lack of the file above does not seem to affect my startup times of `kcalc`.

That instantly fixed the annoying delay. Thanks!
