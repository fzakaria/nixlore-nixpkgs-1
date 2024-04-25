From: "HirschBerge" <HirschBerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal: enabled wayland support
Date: Thu, 25 Apr 2024 00:03:55 +0000
Message-ID: <301944.c2076070174@nixpkgs.nixlore.dev>
In-Reply-To: <301944@nixpkgs.nixlore.dev>
References: <301944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2076070174
X-GitHub-Login: HirschBerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see it hit unstable. I'm happy to test. How do i set the flag, I'm not super familiar?
Would the following, that I'm editing from something I had previously finagled to be working, be correct?
```nix
  nixpkgs.overlays = [
    (self: super: {
     warp-terminal = super.warp-terminal.overrideAttrs (oldAttrs: {
         waylandSupport = true;
         });
     })
  ];
```
I appreciate any corrections in case this is wrong.

EDIT: I moved this to my `flakes.nix` overlay, removed the env variables I was setting from my previous post, and rebuilt. Unfortunately, i still get 
```
 error: WaylandError(Connection(NoWaylandLib)) })
```
Which means that 
```
LD_LIBRARY_PATH = "${pkgs.wayland}/lib";
```
should be set, which I don't see in the diff. 

EDIT 2:
Setting that above variable does indeed allow warp to work normally on Hyprland 0.39 built from source flake today.
