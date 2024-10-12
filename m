From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Sat, 12 Oct 2024 16:06:10 +0000
Message-ID: <347984.c2408611911@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2408611911
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided instead of adding this driver in a single PR and doing some refactors, I will do the refactors in a seperate PR.
This way the package could get merged faster as reviewers have to look at less code.

Also I have some other ideas regarding to all xp-pen drivers in nixpkgs. First of all with this we'd have 3 xp-pen device names: artist-pro-14-gen-2, g430 and deco-01-v2. But similar to the AUR, we could have a v3 (for g430, deco-01-v2 and many others) and a v4 (for artist-pro-14-gen-2 and many other) drivers. Currently for example if someone wants to to use an Innovator 16 device, he'd need to install deco-01-v2 because that has the same major version 3, which is quite confusing.

Another idea: to improve security, instead of giving sudo to a proprietary driver (needed because of udev rules), we could make a NixOS module that loads the udev rule (just like with the [OpenTabletDriver module](https://github.com/gepbird/nixpkgs/blob/xp-pen-init/nixos/modules/hardware/opentabletdriver.nix#L44). This would also make it possible to add a desktop entry, so people who prefer to start it from a GUI application launcher rather than CLI can. However only people on NixOS would benefit from that.

With these future refactors, this would change from a user's perspective. Rather than
```nix
environment.systemPackages = [ pkgs.xp-pen-artist-pro-14-gen-2-driver ];
```
you'd do
```nix
services.xp-pen = {
  enable = true;
  package = xp-pen-v3; # this is optional, omitting it would use the latest v4 driver
};
```

Everything should work as before since I just deleted the refactor commits, but just to be sure, a final short and quick test wouldn't hurt.
@HangedFool I'd love to see you test the upcoming follow PR :)
