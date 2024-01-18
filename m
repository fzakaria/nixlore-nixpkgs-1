From: "3JlOy-PYCCKUi" <3JlOy-PYCCKUi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gamemode is unable to change the processor scheduler
Date: Thu, 18 Jan 2024 22:35:52 +0000
Message-ID: <280976.c1899329034@nixpkgs.nixlore.dev>
In-Reply-To: <280976@nixpkgs.nixlore.dev>
References: <280976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280976#issuecomment-1899329034
X-GitHub-Login: 3JlOy-PYCCKUi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is an upstream change since 1.8, you need to add yourself to the `gamemode` group to change the processor scheduler.

Yes, it works if the group is present, but you need to create the group yourself, maybe it's a good idea to create the group if `programs.gamemode.enable = true;` (in `nixos/modules/programs/gamemode.nix` module)? Arch linux, for example, have `usr/lib/sysusers.d/gamemode.conf` file in gamemode package, that contains `g gamemode - -` for creating gamemode group
