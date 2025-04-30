From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: set ozone-platform-hint=auto for wayland
Date: Wed, 30 Apr 2025 22:30:22 +0000
Message-ID: <403005.c2843510033@nixpkgs.nixlore.dev>
In-Reply-To: <403005@nixpkgs.nixlore.dev>
References: <403005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403005#issuecomment-2843510033
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I meant nixos unstable. I'm currently using nixpkgs from my branch and cursor from there. It works for me regardless if I start it as `cursor --ozone-platform-hint=x11` or `cursor --ozone-platform-hint=auto` (the default on my branch and this PR). I have KWin Debug Console open to confirm it boots up as an X11 window with the first variant and a wayland window with the second.

I'm on nixpkgs-unstable. Running KDE Plasma current with Wayland:
```sh
  # Enable the KDE Plasma Desktop Environment.
  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;
  services.displayManager.defaultSession = "plasma";
``` 

I set the platform flag in response to user reports that `ozone-platform-hint=auto` fails on multiple machines (and confirmed on my own). Would I prefer to use a native wayland window on wayland? Absolutely. But it's broken.

When I try to run with the `auto` platform hint:
* In the KWin Debug console, `desktopWindow` is `false`
* There's an icon in the taskbar that flashes a black window thumbnail but does nothing. 

If you have flag settings that work for you, please use them. If you would like to try and optimize this code, you're welcome to join as a maintainer and handle the resulting issues.
