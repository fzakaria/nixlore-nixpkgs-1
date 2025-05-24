From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome & nixos/gdm: migration out of x11
Date: Sat, 24 May 2025 09:16:52 +0000
Message-ID: <392804.rc2105767206@nixpkgs.nixlore.dev>
In-Reply-To: <392804.rc2105766105@nixpkgs.nixlore.dev>
References: <392804@nixpkgs.nixlore.dev> <392804.rc2105766105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392804#discussion_r2105767206
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix

Or just add another letbinding, `xdmcfg = config.services.xserver.displayManager;`

and use that.

replace, `cfg.setupCommands` -> `xserverCfg.setupCommands`

https://github.com/NixOS/nixpkgs/blob/fe5b2f689e7a5ebd48b45ff68c41b2161e27fb4b/nixos/modules/services/display-managers/gdm.nix#L202 needs to be taken care of the same way as well.
