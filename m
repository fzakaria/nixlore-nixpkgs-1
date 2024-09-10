From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nvidia-container-runtime` fails to run containers with the `-it` flag
Date: Tue, 10 Sep 2024 06:40:42 +0000
Message-ID: <322400.c2339796410@nixpkgs.nixlore.dev>
In-Reply-To: <322400@nixpkgs.nixlore.dev>
References: <322400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322400#issuecomment-2339796410
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @ironicbadger!

> Can confirm I had to enable xserver with nvidia and reboot to get this going.

With this, you mean you had to do `services.xserver.enable = true;` as in the config you show? It shouldn't be necessary to do that if it's a headless machine. Can you confirm?

Besides that, in your config, some comments:

1. The settings you have `hardware.nvidia.*` are also optional, no need to specify them.
1. `virtualisation.docker.enableNvidia` can be removed.
1. `virtualisation.docker.package` can be removed if you are on unstable greater than https://github.com/NixOS/nixpkgs/pull/330109/commits/b381163c0b6e97395d9750d7abc591d9f745112f, given this commit sets Docker 27 as the new default.

So, in principle, the minimum viable config in your case should be (I am referring to nixpkgs at least ad416d066ca1222956472ab7d0555a6946746a80 that is the one I happen to have checked out at the moment):

```nix
  virtualisation.docker.enable = true;
  hardware = {
    graphics.enable = true;
    nvidia.open = false;
    nvidia-container-toolkit.enable = true;
  };
  services.xserver.videoDrivers = [ "nvidia" ];
```

For a headless machine, and:

```nix
  virtualisation.docker.enable = true;
  hardware = {
    graphics.enable = true;
    nvidia.open = false;
    nvidia-container-toolkit.enable = true;
  };
  services.xserver = {
    enable = true;
    videoDrivers = [ "nvidia" ];
  };
```

For a non-headless machine.

I am trying to confirm all this because I'm working on the documentation of this feature, and I'd like to double check that I'm not missing anything. Please, if you have the time it would be amazing if you could confirm that the minimum configuration I did show works for you too. Thank you!
