From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hypridle: only run the service on Hyprland
Date: Thu, 14 Nov 2024 15:34:19 +0000
Message-ID: <355416.c2476725572@nixpkgs.nixlore.dev>
In-Reply-To: <355416@nixpkgs.nixlore.dev>
References: <355416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355416#issuecomment-2476725572
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Option 1 is not feasible without UWSM, we want to have it working without relying on UWSM if possible. A question also arises if Hypridle even works on other compositors.

It might be feasible with other implementations that provide a compositor-specific units. What I'm saying is, there would be no conflict if `WantedBy` would point to multiple different units of different implementations.

> Option 2 is good, but I suppose this will also work when UWSM is enabled? (Does Hyprland implement XDG-activation-condition by itself?)

It should work with any implementation that invokes systemd's `xdg-desktop-autostart.target`. Hyprland AFAIK has no XDG Autostart implementation of its own.
