From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia_x11_latest
Date: Mon, 05 Feb 2024 09:46:10 +0000
Message-ID: <286313.c1926584744@nixpkgs.nixlore.dev>
In-Reply-To: <286313@nixpkgs.nixlore.dev>
References: <286313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286313#issuecomment-1926584744
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is to follow is not a permenant solution but lmaoooo it works I had to test out the pr

The rest of my stuff is on nixos-unstable but I pinned my kernel to that PR's commit until this is fixed XD

I imported the newer nixpkgs in flake inputs and then did this XD

```nix
inputs.nixpkgs_patched.url = "github:nixos/nixpkgs/468a37e6ba01c45c91460580f345d48ecdb5a4db";
```

```nix
  nixpkgs.overlays = [ (self: super: (let
    patched_pkgs = import inputs.nixpkgs_patched {
      inherit (self) system;
      config.allowUnfree = true;
    };
  in {
    linuxPackages = patched_pkgs.linuxPackages;
  })) ];
  hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.stable;
  boot.kernelPackages = pkgs.linuxPackages;

```

I know for a FACT there is a more elegant way to do this but I am a noob.
