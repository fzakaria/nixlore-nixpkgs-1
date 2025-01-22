From: "jarrodsfarrell" <jarrodsfarrell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wivrn: non-free exception for `cuda-merged` due to cmake flag even if not wanting `cudaSupport`
Date: Wed, 22 Jan 2025 20:25:08 +0000
Message-ID: <375191.c2608194841@nixpkgs.nixlore.dev>
In-Reply-To: <375191@nixpkgs.nixlore.dev>
References: <375191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375191#issuecomment-2608194841
X-GitHub-Login: jarrodsfarrell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Loaded it as an overlay,
```nix
# overlays.nix
{ config, pkgs, ... }:
let
  wivrn-cuda-nonfree-fix = import(fetchTarball{
    url = "https://github.com/PassiveLemon/nixpkgs/archive/refs/heads/wivrn-cuda.zip";
  }){};
in
{
  nixpkgs.overlays = [
    (final: prev: {
      wivrn = wivrn-cuda-nonfree-fix.wivrn;
    })
  ];
}
```
and it's no longer stopping a `nixos-rebuild` with a nonfree exception, instead my system builds successfully. I was able to run WiVRn and use `wlx-overlay-s` with no issues.
