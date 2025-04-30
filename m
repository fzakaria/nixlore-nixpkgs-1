From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: allow to select xdg-desktop-portal packages
Date: Wed, 30 Apr 2025 18:15:53 +0000
Message-ID: <403064.c2842893627@nixpkgs.nixlore.dev>
In-Reply-To: <403064@nixpkgs.nixlore.dev>
References: <403064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403064#issuecomment-2842893627
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced this is an upgrade yet.

Rather than having direct overrides be the main way this works and is embedded into someone's NixOS configuration, maybe it would be better to write a NixOS module for Zoom. That way, the sum total of the configuration could be taken into effect.

1. If `programs.hyprland.enable`, then this override
2. If `services.xserver.desktopManager.gnome.enable`, then a different override
3. etc

The best option would be one where the relevant tools are landed in the bwrap at _runtime_, rather than at system build time, based on `xdg.portal` and other configurations. Late binding, where the bwrap isn't aware of them during build, but if they're part of the system, makes use of them.
