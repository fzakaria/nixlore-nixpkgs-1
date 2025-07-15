From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: nextcloud-setup/networking circular dependency
Date: Tue, 15 Jul 2025 15:33:00 +0000
Message-ID: <425417.c3074162936@nixpkgs.nixlore.dev>
In-Reply-To: <425417@nixpkgs.nixlore.dev>
References: <425417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425417#issuecomment-3074162936
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nextcloud behaves correct here, this is another instance of a long-standing bug around NixOS containers that have _by design_ no network connectivity while booting up since the host-side is only configured after the machine started up. See also https://github.com/NixOS/nixpkgs/issues/389104, https://github.com/NixOS/nixpkgs/issues/75951, https://github.com/NixOS/nixpkgs/issues/69414.

Another way to work around this is to forcefully override the `Type=oneshot` part of `systemd.services.nextcloud-setup` (and all the other necessary settings to have proper bootup). You may also try if using networkd instead of scripted networking solves your problem, but no guarantees on that given there's a bunch of manual work in the units when using nixos containers.

But this is nothing that should end up in nixpkgs: in the end it's an implementation problem of containers to my knowledge, this is the only runtime impacted by this.
