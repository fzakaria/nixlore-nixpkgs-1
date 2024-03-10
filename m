From: "arsfeld" <arsfeld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Sun, 10 Mar 2024 04:13:04 +0000
Message-ID: <294588.c1987063555@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-1987063555
X-GitHub-Login: arsfeld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the issue is that my `services.nextcloud.datadir` was set to a ZFS mounted directory and for some reason `systemd-tmpfiles` was not able to generate the correct `config.override.php` file. 

Removing the custom `datadir` and copying the `config.php` over to `/var/lib/nextcloud/config` made it work again.

This kind of sucks though, my root disk is small and my Nextcloud files are big and stored in a separate ZFS pool, with this I'll either use symlinks or the S3 object store. But what's more worryingly is that this change has the potential of borking a Nextcloud installation.

@Ma27 any ideas?
