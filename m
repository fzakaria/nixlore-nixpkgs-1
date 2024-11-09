From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sat, 09 Nov 2024 00:58:36 +0000
Message-ID: <347651.c2465954692@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2465954692
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah this is the same weird syntax that portals also use to limit in which desktops they run.

[Nothing weird](https://specifications.freedesktop.org/desktop-entry-spec/latest/recognized-keys.html#key-onlyshowin)

> is there a specific reason to prefer graphical-session over the wayland-session@ for these?

Compactness, `PartOf` just propagates stop and restart actions.

> Same question for After=wayland-session@: is there a reason for that or would Before also work; making the wayland-session@ target the point at which the hyprland-session would be considered up?

The order is: 
1. wayland-wm@.service, wayland-session-waitenv.service
2. wayland-session@.target
3. graphical-session.target. 

hypridle needs `WAYLAND_DISPLAY`. Usually this is guaranteed by `After=graphical-session.target`, but since you want it before that, there needs to be another `After` that is still ordered after compositor's unit. It's either compositor's unit itself, or an intermediary target.
