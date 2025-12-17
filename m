From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical freeze on boot
Date: Wed, 17 Dec 2025 13:05:31 +0000
Message-ID: <328972.c3665270723@nixpkgs.nixlore.dev>
In-Reply-To: <328972@nixpkgs.nixlore.dev>
References: <328972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-3665270723
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After https://github.com/NixOS/nixpkgs/pull/470229 I stopped being able to start Xorg. Removing the [workaround](https://github.com/NixOS/nixpkgs/issues/328972#issuecomment-3008873999) fixed that problem and no longer causes the bug described in the OP. Perhaps it has been fixed in the upstream driver?

After removing the workaround, because I have multiple monitors with different resolutions, the TTY had some artifacts outside its bounds where it showed gibberish (sorry for the terrible picture):

https://github.com/user-attachments/assets/04e0002d-e81c-4e46-945d-6611381ea607

I fixed this by setting `boot.loader.systemd-boot.consoleMode = "auto";`: https://github.com/diogotcorreia/dotfiles/commit/adec64211c89040eef2c01371808ed34d17c44eb
