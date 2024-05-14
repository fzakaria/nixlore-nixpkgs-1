From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `xserver.autorun` to false no longer prevents a display manager from starting
Date: Tue, 14 May 2024 23:16:04 +0000
Message-ID: <311683.c2111312710@nixpkgs.nixlore.dev>
In-Reply-To: <311683@nixpkgs.nixlore.dev>
References: <311683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311683#issuecomment-2111312710
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably because of https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/graphical-desktop.nix#L45 which is required for SDDM on Wayland where no xserver is started at all. The easiest fix is probably to set systemd.defaultUnit to multi-user.target.
