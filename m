From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Nextcloud datadir change tricks writing config.php
Date: Wed, 05 Feb 2025 18:15:41 +0000
Message-ID: <369585.c2637681691@nixpkgs.nixlore.dev>
In-Reply-To: <369585@nixpkgs.nixlore.dev>
References: <369585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369585#issuecomment-2637681691
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Interesstingly, when I change the datadir in the config to datadir="/var/lib/test4"; and then do sudo nixos-rebuild switch, it creates the config.php without any issues, that is, opening the ip in the browser shows me hte login prompt rather than the error message

The problem is most likely that the permissions of `/home/test4` are too strict (for good reason), i.e. no permissions for `other`.
Whose homedir is that? And does the user share any groups with Nextcloud?

Anyways, my guess is that this is also an unsafe path transition (a longer description of this is in the Nextcloud-section of the NixOS manual). You can check if that's the case by checking the logs of `systemd-tmpfiles-setup` after deploying such a config.
