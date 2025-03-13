From: "boomshroom" <boomshroom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/limine: init module
Date: Thu, 13 Mar 2025 08:26:50 +0000
Message-ID: <386368.c2720358902@nixpkgs.nixlore.dev>
In-Reply-To: <386368@nixpkgs.nixlore.dev>
References: <386368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386368#issuecomment-2720358902
X-GitHub-Login: boomshroom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice until trying it out but... What's this? https://github.com/NixOS/nixpkgs/blob/b62d2a95c72fb068aecd374a7262b37ed92df82b/nixos/modules/system/boot/loader/limine/limine-install.py#L320C56-L321C1

Why are the extra files being placed underneath limine's directory rather than at the path that I told it to?

I guess this is so that it's easier for the script to remove them, but considering that things you'd want to add are generally rather particular about where they go, an alternate solution would probably be ideal.

Systemd-boot's installer has a `.extra-files` subdirectory of `EFI/NixOS` that contains empty files with sub-path matching the actual path of the file, and it then uses those to determine what it needs to delete.
