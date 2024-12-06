From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `xserver.autorun` to false no longer prevents a display manager from starting
Date: Fri, 06 Dec 2024 13:36:22 +0000
Message-ID: <311683.c2523273247@nixpkgs.nixlore.dev>
In-Reply-To: <311683@nixpkgs.nixlore.dev>
References: <311683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311683#issuecomment-2523273247
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we make it so setting
```nix 
services.xserver.autorun = false
``` 
automatically sets 
```nix
systemd.defaultUnit = lib.mkForce "multi-user.target";
```
or should we atleast add it to ```man configuration.nix``` as a comment under the autorun setting so the user knows to declare it manually?  

From my experience I don't think setting ```autorun = false``` has worked for over a year now.
