From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Mon, 11 Nov 2024 01:18:30 +0000
Message-ID: <347651.c2467050883@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2467050883
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it, we do want to depend on the wm service then.

I've been running with these constraints on two machines, one with two hypridle instances and it's working mighty fine so far. It's really blissful when things just work like that; really impressed with uwsm's function so far. 

> Binary name or Desktop Entry ID, whichever you run `uwsm start` with.

Slightly OT but what is this "Desktop Entry ID"? That's not a field I could find in the [specification](https://specifications.freedesktop.org/desktop-entry-spec/latest/recognized-keys.html).

Basically, we're doing this right now:

https://github.com/NixOS/nixpkgs/blob/5812399690b88187502ee93b3e3f0856628ba010/nixos/modules/programs/wayland/uwsm.nix#L16-L20

Which explicitly starts the binary via uwsm CLI. How would we do it using the desktop entry id instead?
