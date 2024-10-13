From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: fix race between namespace setup and resolvconf
Date: Sun, 13 Oct 2024 17:05:24 +0000
Message-ID: <348305.c2409052644@nixpkgs.nixlore.dev>
In-Reply-To: <348305@nixpkgs.nixlore.dev>
References: <348305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348305#issuecomment-2409052644
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and there is apparently no way to control this with the usual After=, Wants= etc.

I think the bug here is that `resolvconf.service` incorrectly uses `Type=simple`.

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/config/resolvconf.nix#L141

`Type=simple` are considered "started up" after `fork()`. At that point the file doesn't exist yet.  Ordering on `Type=simple` and `Type=exec` units is mostly non-sensical


Ordering only works on `Type=notify`, `Type=forking` and `Type=oneshot`. It looks to me like `resolvconf.service` could be a `Type=oneshot`?  Then you're usre that the file exists at the moment it is considered "started up"
