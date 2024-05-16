From: "Anomalocaridid" <Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add nixos/ly module and package update
Date: Thu, 16 May 2024 18:01:01 +0000
Message-ID: <297434.c2115878489@nixpkgs.nixlore.dev>
In-Reply-To: <297434@nixpkgs.nixlore.dev>
References: <297434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297434#issuecomment-2115878489
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, that's too bad. Apparently ly needs the systemd user session to be started. In that case you could experiment with the home-manager setting to [disable systemd support](https://nix-community.github.io/home-manager/options.xhtml#opt-wayland.windowManager.hyprland.systemd.enable)

Strangely, setting `wayland.windowManager.hyprland.systemd.enable = false` does not seem to have any noticeable effect.

I also tried working around it by setting `wayland.windowManager.hyprland.systemd.extraCommands = [ "systemctl --user restart hypridle.service" ]`, but that did not seem to change anything either.
