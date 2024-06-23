From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: set path order for systemd user services
Date: Sun, 23 Jun 2024 13:20:26 +0000
Message-ID: <320737.c2184986851@nixpkgs.nixlore.dev>
In-Reply-To: <320737@nixpkgs.nixlore.dev>
References: <320737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320737#issuecomment-2184986851
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that https://github.com/hyprwm/Hyprland/pull/6640 has been merged, we can remove this option, in the next 0.42 release.

Meanwhile there is [services.xserver.updateDbusEnvironment](https://search.nixos.org/options?channel=unstable&show=services.xserver.updateDbusEnvironment&from=0&size=50&sort=relevance&type=packages&query=dbus), which has incomplete implementation (does not work on Hyprland). I plan to rework the option and make it like how Hyprland handles it using `systemctl --import-environment` and include the option to specify variables to import.
https://github.com/NixOS/nixpkgs/blob/30a039c9ad420e669625680569cbbfdaed4116c8/nixos/modules/services/x11/display-managers/default.nix#L267
