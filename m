From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nautilus-open-any-terminal: only set NAUTILUS_4_EXTENSION_DIR in non GNOME environment
Date: Sat, 21 Sep 2024 07:57:27 +0000
Message-ID: <343447.r2319684506@nixpkgs.nixlore.dev>
In-Reply-To: <343447@nixpkgs.nixlore.dev>
References: <343447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343447#pullrequestreview-2319684506
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pathsToLink change is fine.

That env var set by GNOME environment and it won't be set automatically if the user does not use GNOME, like using KDE, or Hyprland. In those cases the functionality will break.
Since `NAUTILUS_4_EXTENSION_DIR` is set by gnome option (services.xserver.desktopManager.gnome.enable) instead, I think we can guard this with `mkIf` or even `mkDefault`.
