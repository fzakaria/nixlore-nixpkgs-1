From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sun, 10 Nov 2024 18:58:26 +0000
Message-ID: <347651.c2466846604@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2466846604
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [The decision was reached upstream](https://github.com/hyprwm/Hyprland/pull/8339) to recommend using https://github.com/Vladimir-csp/uwsm/ as the "official" method to launch Hyprland as a systemd unit.

Perhaps, we should be providing a `withUWSM` option for the hyprland module then? It would replace the vanilla `wayland-sessions/hyprland.desktop` file, such that DMs will use UWSM when starting Hyprland. This can have benefits like initializing proper targets like `graphical-session.target`.
