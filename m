From: "willat8" <willat8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: tray icon not visible on 24.11 (sway/waybar)
Date: Sun, 08 Dec 2024 10:50:56 +0000
Message-ID: <363000.c2525587362@nixpkgs.nixlore.dev>
In-Reply-To: <363000@nixpkgs.nixlore.dev>
References: <363000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363000#issuecomment-2525587362
X-GitHub-Login: willat8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, nothing to do with Steam after all (sorry). For others who might encounter this, #340874 now includes a systemd user unit if you have `programs.waybar.enable = true;`, like I had. But with sway it seems the proper way to launch waybar is still via `bar { swaybar_command waybar }`. The bar launched by the user unit isn't hooked up to the dbus session correctly (because it's not started by sway which is started with `dbus-run-session`). I assume this is why Steam isn't able to show the tray icon.

Solution for me was to remove `programs.waybar.enable = true;` to prevent the user unit from being installed, and revert back to launching with `bar { swaybar_command waybar }` in `~/.config/sway/config`.
