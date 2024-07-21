From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OBS-Studio + decklink + blackmagic-desktop-video does not display Intensity Pro 4k.
Date: Sun, 21 Jul 2024 14:43:16 +0000
Message-ID: <328925.c2241634622@nixpkgs.nixlore.dev>
In-Reply-To: <328925@nixpkgs.nixlore.dev>
References: <328925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328925#issuecomment-2241634622
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya, so a couple things:

First off, `hardware.decklink.enable` already pulls in the kernel module for your currently configured kernel, the system package, and enables the systemd service (see the [source file](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/decklink.nix) for reference). So you don't need to pull in `blackmagic-desktop-video` or `linuxKernel.packages.linux_zen.decklink` manually (there's no harm in doing so, it's just unnecessary).

`blackmagic-desktop-video` also doesn't provide any udev rules (device access is handled via the `DesktopVideoHelper` service), so listing it in `services.udev.packages` doesn't do anything.

To get the plugin to show up in OBS, it needs to be made aware of it explicitly. As you've already discovered, you can do this by setting your `LD_LIBRARY_PATH` to include the plugin's path. My config looks like this:

```nix
hardware.decklink.enable = true;

environment.sessionVariables = {
  LD_LIBRARY_PATH = [
    "${pkgs.blackmagic-desktop-video}/lib"
  ];
};
```

This is the minimum config required to make my hardware work in NixOS.

Alternatively, instead of globally appending to `LD_LIBRARY_PATH`, you can also pull in OBS with the `decklinkSupport` argument set, like so:

```nix
environment.systemPackages = [
  (pkgs.obs-studio.override {
    decklinkSupport = true;
  })
];
```

Note however that this approach will require compiling OBS from source every time there's an update.

---

Finally, if you've managed to get to the point where OBS recognizes your device but doesn't display anything, I'd suggest changing the `Mode` to something else (I've personally found that `Auto` rarely works - if ever). You might also have to fiddle around with the `Pixel Format` values.

Hope this information is helpful to you, let me know how it goes for you!
