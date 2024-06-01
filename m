From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{hyprland, wayland-common}: disable wlr portal for hyprland, enable xdg autostart for all wayland compositors
Date: Sat, 01 Jun 2024 16:52:28 +0000
Message-ID: <315827.c2143512202@nixpkgs.nixlore.dev>
In-Reply-To: <315827@nixpkgs.nixlore.dev>
References: <315827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315827#issuecomment-2143512202
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mechanism behind the option on Nixpkgs is just a [systemd service](https://github.com/NixOS/nixpkgs/blob/ad57eef4ef0659193044870c731987a6df5cf56b/nixos/modules/services/x11/desktop-managers/none.nix#L36).

I feel like Home Manager, by itself, has a nice mechanism for avoiding conflicts. 
For example, some bash and zsh options are enabled by default in nixos configuration, but if their counterpart options are disabled in home manager module, NixOS respects and prioritises Home manager modules. 

I believe if any actions are to be needed, they need to be performed on the Home Manager side. Home manager bases its development off Nixpkgs master, not the other way around.
