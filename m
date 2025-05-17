From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegram-desktop: seg faults when going into settings
Date: Sat, 17 May 2025 13:40:46 +0000
Message-ID: <405320.c2888401543@nixpkgs.nixlore.dev>
In-Reply-To: <405320@nixpkgs.nixlore.dev>
References: <405320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405320#issuecomment-2888401543
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess a weird state in the nix version. Of course the flatpak is entirely seperate so that's probably the reason you didn't encounter the crash. From what you said it sounds like it might have to do with your local `QT_QPA_PLATFORMTHEME` and `qt6ct` settings (especially since you are on Hyprland, because on Plasma these are always unset and globally managed by the shell), as those are not picked up by `flatpak` by default.

Happy to hear it magically fixed itself. I guess the solution for anyone reading this in the future is cleaning up these QT settings and/or (re)moving `~/.local/share/TelegramDesktop` to make sure you start fresh.
