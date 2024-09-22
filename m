From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 22:59:21 +0000
Message-ID: <308097.c2367003409@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2367003409
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you do this exactly? I want to do the same thing for my flake for the time being until that opencv issue gets fixed.

The way I’m doing this is apparently cursed and breaks some stuff so I need to change it

**Apparently** the correct way of doing this is adding like
`pkgs-alvr.url = "github:jopejoe1/nixpkgs/alvr-src";` to your flake inputs, and then doing an overlay like

```nix
{ inputs, ... }:
{
  nixpkgs.overlays = [(final: prev: {
    pkgsAlvr = import inputs.pkgs-alvr {
      localSystem = final.stdenv.hostPlatform.system;
      config.cudaSupport = true;
    };
  })];
}
```

And then I think you should be able to add `pkgs.pkgsAlvr.alvr` to your `environment.systemPackages`.

If you wanna have cuda for your whole system except for broken stuff, I believe it’d be something along these lines:

```nix

{ inputs, ... }:
{ 
  nixpkgs.config.cudaSupport = true;
  nixpkgs.config.allowUnfree = true;
  nixpkgs.overlays = [(final: prev: {
    pkgsAlvr = import inputs.pkgs-alvr {
      localSystem = final.stdenv.hostPlatform.system;
      config.cudaSupport = true;
    };
    pkgsNoCu = import inputs.nixpkgs {
      localSystem = final.stdenv.hostPlatform.system;
      config.cudaSupport = false;
    };
    pkgsBlaBla = […];
  })];
} 
```

And then do `pkgs.pkgsNoCu.something` instead of `pkgs.something` for packages that you do not want to be compiled with cudaSupport.


Note that I haven’t actually tried doing it this way yet, I’m currently using a different but “wrong” way that seems to be able to break some stuff. The way I listed above is the way a friend of mine from college who’s a super nix pro (I’m still a bit of a noob-ish when it comes to nix) recommended me to do it (reading your flake, based on the commented stuff, I think you used misterio77’s model config as a base, right? He’s actually friend I’m talking about here!), but I’m yet to refactor my flake to use it that way.


(I think this might be getting a bit off-topic for this PR, so sorry if anyone ends up being bothered by this notification :) )
