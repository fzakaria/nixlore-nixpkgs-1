From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud non-default datadir results in empty configuration directory
Date: Tue, 19 Nov 2024 12:28:51 +0000
Message-ID: <356973.c2485582337@nixpkgs.nixlore.dev>
In-Reply-To: <356973@nixpkgs.nixlore.dev>
References: <356973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356973#issuecomment-2485582337
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What do you mean exactly

My current theory is that the `override.config.php` was written to `/mnt/storage/nextcloud/config` _before_ the filesystem got mounted.

> and then restart nextcloud-setup.service manually, there is nothing, just the empty mount folder

The file doesn't get created by `nextcloud-setup`, but earlier, by systemd-tmpfiles.

But given that this doesn't exist in there without a mount, this doesn't seem to be the case anyways.

Is there anything interesting in the logs from `systemd-tmpfiles`?
Also, can you reproduce the problem with a different home/datadir (that isn't `/var/lib/nextcloud`, but also not a mount-point)? Would be good to know whether or not this is related to the mount.
