From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [osu-lazer-bin] File picker can't access any files or home directories
Date: Fri, 10 Jan 2025 10:47:52 +0000
Message-ID: <372467.c2582405292@nixpkgs.nixlore.dev>
In-Reply-To: <372467@nixpkgs.nixlore.dev>
References: <372467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372467#issuecomment-2582405292
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit to add: Turns out I had some bugged filenames in my ~/Music folder. When mounting my backup from my previous system in Pika Backup / Vorta and just copying the main folders over with Dolphin, it created the folder structure OK, but gave up as soon as it ran into a file it couldn't copy. I tried copying individual subdirectories from backup, and it worked...

So you had a bunch of empty directories If I understand correctly.

> ### From the root run (to render permissions irrelevant, but breaks libbass)

> Request to https://api.github.com/repos/ppy/osu/releases/latest timed out after 10 seconds idle

Seems like a lot of requests are timing out, it was probably fixed after you rebooted.

Also running GUI apps with `sudo` is rarely recommended (you even get a notification in the game about it). Instead try fixing the permissions. (`chown $USER /path/to/music` and `chmod u+rw /path/to/musci`)

> ### From a clean install (~/.local/share $ mv osu osu.bak) as myself from home-manager after a reboot (reverting the sudo nixos-rebuild test equivalent)

This looks good, no exceptions.

> I also tried running with my main data folder, and it works too now? Huh. Maybe it just needed a reboot or something? I don't know.

Maybe you tinkered with networking and that was causing some issues? The last time I built my config on a clean NixOS system, it switched some low level networking thing to NetworkManager, and my ssh session dropped. Restarting it manually fixed the issue.
