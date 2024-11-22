From: "aloop" <aloop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin hardware acceleration crashes after update
Date: Fri, 22 Nov 2024 00:16:18 +0000
Message-ID: <356535.c2492612489@nixpkgs.nixlore.dev>
In-Reply-To: <356535@nixpkgs.nixlore.dev>
References: <356535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356535#issuecomment-2492612489
X-GitHub-Login: aloop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's pretty close to what I'm currently doing, though I'm on nixos-unstable for everything other than `intel-compute-runtime`.

As a flake input I also have:

```nix
nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-24.05";
```

Also in the flake, for my system with jellyfin I have the following module defining an overlay (so I access nixpkgs-stable via pkgs.stable)

```nix
{
  nixpkgs.overlays = [
    (final: prev: {
      stable = import nixpkgs-stable {
        system = prev.system;
        config.allowUnfree = true;
      };
    })
  ];
}
```

And then in that system's configuration:

```nix
hardware.graphics = {
  extraPackages = with pkgs; [
    intel-media-driver
    libva-vdpau-driver
    stable.intel-compute-runtime
    vpl-gpu-rt # QSV on 11th gen or newer
    intel-media-sdk # QSV up to 11th gen
  ];
};
```
