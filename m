From: "21paradox" <21paradox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer/cd-dvd: loadfont check before gfxterm init, to prevent crash in nonuefi graphic card platform
Date: Thu, 03 Oct 2024 00:56:25 +0000
Message-ID: <345984.c2390294555@nixpkgs.nixlore.dev>
In-Reply-To: <345984@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984#issuecomment-2390294555
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not understanding how this prevents `gfxterm` crashing on some systems. You're not preventing `insmod gfxterm` when the `loadfont` fails; that's not a part of the condition. You've just put it behind the `"$textmode" == "false"` condition.

the method i choose is to load a falllback unicode font, to replace the default dejavu font.  so i don't have to add an if/else in the gfxterm bootstrap process (because unicode.pf2 is small enough, gfxterm will bootstrap normally).
