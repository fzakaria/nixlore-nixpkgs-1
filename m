From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud installation is broken after update to latest unstable
Date: Sun, 10 Mar 2024 16:27:59 +0000
Message-ID: <294588.c1987286113@nixpkgs.nixlore.dev>
In-Reply-To: <294588@nixpkgs.nixlore.dev>
References: <294588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294588#issuecomment-1987286113
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At first I had an error because the config.override.php file could not be found (and it failed to flock it). It was a symlink pointing to a non-existing file. I removed it, then got an error that the apps folder was not writable.

Which component raised the error? I.e. `nextcloud-setup`? `systemd-tmpfiles`?
And I'd like to see logs of that.

> I've now removed the config.php file in hopes it would recreate it, but instead it creates an empty file and complains the config is invalid. I'm not sure what to do next.

Restore from backup.
`config.php` isn't managed by NixOS, but by Nextcloud. Despite what the name suggests its effectively state (and yes, I'm not very happy that configuration - i.e. `override.config.php`- and state is so close together).

> It seems the issue is that my services.nextcloud.datadir was set to a ZFS mounted directory and for some reason systemd-tmpfiles was not able to generate the correct config.override.php file.

So, Nextcloud lives in a `/nextcloud` directory which is its own dataset? Is it mounted at boot (i.e. in stage1) or in stage2 with a systemd service?

> Removing the custom datadir and copying the config.php over to /var/lib/nextcloud/config made it work again.

I'm afraid I'm not following. Why do you need to copy _to_ `/var/lib/nextcloud/config` after removing the option? That's the default?
