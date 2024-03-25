From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] power-profiles-daemon: 0.13 -> 0.20
Date: Mon, 25 Mar 2024 16:24:01 +0000
Message-ID: <289748.c2018399718@nixpkgs.nixlore.dev>
In-Reply-To: <289748@nixpkgs.nixlore.dev>
References: <289748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289748#issuecomment-2018399718
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@paperdigits here is a way to use it on stable 23.11 with an overlay, I haven't seen any issue on my side :
```nix
  7   │ let
  8   │   unstable = import <nixos-unstable> { config = { allowUnfree = true;}; };
in 
{
...
  47   │   ## Using power-profiles-daemon latest from unstable
  48   │   nixpkgs.overlays = [ (final: prev: {
  49   │     power-profiles-daemon =  unstable.power-profiles-daemon;
  50   │     })
  51   │   ]; 
  52   │ 
  53   │   services.power-profiles-daemon.enable = true;
```
