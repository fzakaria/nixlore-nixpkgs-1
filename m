From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Sat, 04 Oct 2025 13:18:26 +0000
Message-ID: <420002.c3368221347@nixpkgs.nixlore.dev>
In-Reply-To: <420002@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#issuecomment-3368221347
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed some dependencies from the closure that seemed unused according to `LD_DEBUG=libs` and `ltrace`, including gtk2 (:tada:). I also referenced the [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=vintagestory&id=2af114d7ad02ddc54719aa83be51d918c2d21a0b), which only `depends` on .net 8, open{G,A}L and glibc. We seem to also need cairo or it crashes.

I'm saying this because even though it works on my hardware (most notably, an NVidia graphics card) it might not work on all. Testing would be appreciated!
