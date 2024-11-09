From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hypridle: hypridle incorrectly starts on other DEs as it is wantedBy `graphical-session.target`
Date: Sat, 09 Nov 2024 00:15:29 +0000
Message-ID: <347651.c2465928665@nixpkgs.nixlore.dev>
In-Reply-To: <347651@nixpkgs.nixlore.dev>
References: <347651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/347651#issuecomment-2465928665
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know how systemd-xdg-activation-condition is supposed to be used but it doesn't smell nice at first smell IMHO. If we can, we should declare proper dependencies on the correct targets. If users want it to be used in other targets too, they need to explicitly declare that.

As for declaring the dependency relation:

1. Hyperidle should be started with the hyprland session
2. Only after the compositor is up
3. The graphical session should only be considered up once hypridle is up (or has failed to start)
4. Hypridle should stop when the session is brought down

That should mean:

```nix
{
  wantedBy = [ "wayland-session@Hyprland.target" ];
  after = [ "wayland-wm@Hyprland.service" ];
  before = [ "wayland-session@Hyprland.target" ]; # or graphical-session.target?
  partOf = [ "wayland-session@Hyprland.target" ];
}
```

right?

cc @Vladimir-csp on guidance on how the uwsm's units are supposed to be used in cases like this.
