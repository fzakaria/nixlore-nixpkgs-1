From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sun, 10 Nov 2024 00:45:44 +0000
Message-ID: <347651.c2466527906@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2466527906
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hypridle needs `WAYLAND_DISPLAY`. Usually this is guaranteed by `After=graphical-session.target`, but since you want it before that, there needs to be another `After` that is still ordered after compositor's unit. It's either compositor's unit itself, or an intermediary target.

Isn't this precisely what you made `wayland-wm-env@.service` for? Can't I just make the unit `After` this?

***

I tried changing the name of the compositor using our NixOS module but I was quite confused to find out that lower-casing it doesn't work; uwsm always generates it uppercase. How does the compositor name generation for unit names work? Does it just take the binary's name?
