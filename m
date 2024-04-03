From: "nicomem" <nicomem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DaVinci Resolve Installation Issue: Crashes on Launch from nixpkgs-23.11, release-23.11, or unstable Branches.
Date: Wed, 03 Apr 2024 21:36:46 +0000
Message-ID: <278284.c2035641205@nixpkgs.nixlore.dev>
In-Reply-To: <278284@nixpkgs.nixlore.dev>
References: <278284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278284#issuecomment-2035641205
X-GitHub-Login: nicomem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have an AMD GPU (RX 6950 XT), but on `nixos-unstable` the `davinci-resolve` package does not crash.

I have set-up OpenCL GPU acceleration as indicated in the [NixOS Manual](https://nixos.org/manual/nixos/unstable/#sec-gpu-accel-opencl-amd) by adding this to my configuration:
```nix
{
  hardware.opengl.extraPackages = [
    rocmPackages.clr.icd
  ];
}
```

Without this, `davinci-resolve` is launching, but indicates that it does not find any GPU it can use.
With this, `davinci-resolve` is launching with no crash and my GPU is showing in the `Memory and GPU` settings tab.
