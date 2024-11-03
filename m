From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-install` attempts to execute activation script
Date: Sun, 03 Nov 2024 20:21:45 +0000
Message-ID: <353476.c2453565132@nixpkgs.nixlore.dev>
In-Reply-To: <353476@nixpkgs.nixlore.dev>
References: <353476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353476#issuecomment-2453565132
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jackwilsdon informed me that I was looking in the wrong place. It turns out the culprit here is `nixos-enter`, which fires the activation script in order to subsequently execute `/run/current-system/bin/switch-to-configuration boot`.

This causes an issue for me in particular because my activation scripts attempts to link files from my persistent drive to my ephemeral root. Basic idea is if the file doesn't exist, it creates an empty placeholder and links that. This causes `/etc/machine-id` to be empty since it obviously doesn't exist on a first install, which then subsequently breaks `systemd-boot`s install bootloader, since the file is fully empty.

It doesn't seem like this is something that could reasonably be resolved on nixpkgs end, so instead I'll opt for a solution on my end, especially since its my own changes that caused this.
