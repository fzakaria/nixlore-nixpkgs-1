From: "Vladimir-csp" <Vladimir-csp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sun, 10 Nov 2024 23:39:14 +0000
Message-ID: <347651.c2466989353@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2466989353
X-GitHub-Login: Vladimir-csp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I don't follow. Could you elaborate?
> 
> (I meant `wayland-wm-env@Hyprland.service` btw, I know how the systemd templating works.)

Sorry, I didn't notice `-env` part in the question and just copypasted. `wayland-wm-env@.service` sets session variables (`XDG_CURRENT_DESKTOP`, etc), loads shell profile, plugins, additional env files, and manages loading environment delta into systemd and preparations for subsequent cleanup. All this is part of `graphical-session-pre.target` and happens before compositor is started, so there is no `WAYLAND_DISPLAY` at this point.
