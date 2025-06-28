From: "nipsy" <nipsy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: amdgpu still broken on 20250621
Date: Sat, 28 Jun 2025 17:26:16 +0000
Message-ID: <419838.c3015847728@nixpkgs.nixlore.dev>
In-Reply-To: <419838@nixpkgs.nixlore.dev>
References: <419838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419838#issuecomment-3015847728
X-GitHub-Login: nipsy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to confirm, [#420231](https://github.com/NixOS/nixpkgs/pull/420231) resolves the issue for me (9070XT). Thanks for the quick fix!

Interestingly enough for me, linux-firmware-20250624 (and 6.15.4) on a 9070 XT (and 9950X3D, disabled in BIOS) fixed the main issue from before with the display being entirely off after boot, but seemed to have introduced a new issue.  Using i3 under X11 (with picom as a compositor) and ghostty as my terminal, the entire terminal interface was updating strangely where it almost seemed like the frame buffer simply wasn't updating on every refresh as it would do normally, but was rather stuck some number of seconds in the past until I jammed the keyboard a few times and then the screen would refresh to some future point in time, but even then, not necessarily the most recent, up to date version of the screen.  Something with buffer refresh/redraw behavior was very off.

Back to my last, known good configuration sadly, which was 6.15.3 and linux-firmware-20250613.  I guess at some point I might get desperate and see if I can mix and match the older firmware with the newer kernel via some of the cute overlays people have done above going the other direction.  Who knows how broken that would be though.
