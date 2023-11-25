From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxGTK32: fix console crash
Date: Sat, 25 Nov 2023 08:30:26 +0000
Message-ID: <269587.c1826253738@nixpkgs.nixlore.dev>
In-Reply-To: <269587@nixpkgs.nixlore.dev>
References: <269587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269587#issuecomment-1826253738
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe this is a good point to repeat that i don't actually have an objection to including this change...

Ha, yes, good to know :-D

I managed to test sway now in a VM (for reference: https://github.com/NixOS/nixpkgs/issues/147392 helped. and the NixOS sway tests).
The error is _not_ present in sway. So I managed to reproduce your working sample.

To sum up:

- `veracrypt --text` fails on KDE
- `veracrypt --text` fails on Gnome
- `veracrypt --text` works on wayland/sway
- independent of `veracrypt` or `wxWidgets` version
- This patch fixes the failed cases on KDE and Gnome
