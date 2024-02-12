From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Mon, 12 Feb 2024 22:08:18 +0000
Message-ID: <283083.c1939675972@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1939675972
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://code.videolan.org/videolan/vlc/-/issues/27707#note_423200 As I pointed out to deaf ears, yes there is a bug in `libva-vdpau-driver` (which can totally be fixed by cherry-picking the right patch) - but on top of that VLC tries to initialize it regardless of any setting or preference.

I can however confirm that the crash seems to be related to attempting and failing to initialize HW acceleration with VAAPI first, regardless of whether `libva-vdpau-driver` is installed or not. If I invoke the broken ffmeg from command line and ask it to use VDPAU directly, it does so happily.

Anyway, PR to cherry-pick the patch is here: https://github.com/NixOS/nixpkgs/pull/288398
