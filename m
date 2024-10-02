From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer/cd-dvd: loadfont check before gfxterm init, to prevent crash in nonuefi graphic card platform
Date: Wed, 02 Oct 2024 22:58:12 +0000
Message-ID: <345984.r2344265246@nixpkgs.nixlore.dev>
In-Reply-To: <345984@nixpkgs.nixlore.dev>
References: <345984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345984#pullrequestreview-2344265246
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not understanding how this prevents `gfxterm` crashing on some systems. You're not preventing `insmod gfxterm` when the `loadfont` fails; that's not a part of the condition. You've just put it behind the `"$textmode" == "false"` condition.
