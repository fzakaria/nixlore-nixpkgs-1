From: "21paradox" <21paradox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer/cd-dvd: loadfont check before gfxterm, to prevent crash in entering iso installation
Date: Wed, 02 Oct 2024 10:32:19 +0000
Message-ID: <345848.c2388317178@nixpkgs.nixlore.dev>
In-Reply-To: <345848@nixpkgs.nixlore.dev>
References: <345848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345848#issuecomment-2388317178
X-GitHub-Login: 21paradox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still highly skeptical that `loadfont` is actually a good way to detect if we should `gfxterm`. You mentioned [on discourse](https://discourse.nixos.org/t/nix-iso-unable-to-boot-in-uefi-mode-but-other-distros-can/16473/38) that clonezilla is doing this but they're [using the `unicode` font](https://github.com/stevenshiau/clonezilla/blob/e74279b16b78013c087045ad5527e4159969e75e/sbin/ocs-live-boot-menu#L543). And they _also_ don't explain the reasoning for this with a comment or anything, not even a commit message; the condition was just already there in the initial commit 12 years ago.
> 
> It's possible this is a good way to do it, but I'm not keen to add arcane copy-paste from 12 year old code that no one seems to actually understand. If this is actually an improvement, we need to understand _why_ and express that in some comments. Without knowing, this is as likely to break odd systems as it is to fix other odd systems.

Indeed true, using font as feature detection is weird., And the font problem shoud not affect gfxterm or  textmode . i will close this make a new pr.
