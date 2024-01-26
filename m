From: "samhug" <samhug@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/cosmic: init; nixos/cosmic-greeter: init
Date: Fri, 26 Jan 2024 17:40:34 +0000
Message-ID: <267099.c1912436464@nixpkgs.nixlore.dev>
In-Reply-To: <267099@nixpkgs.nixlore.dev>
References: <267099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267099#issuecomment-1912436464
X-GitHub-Login: samhug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this and it failed to start due to what appears to be a hardcoded path to `xdg-desktop-portal-cosmic`.
> 
> ```
> thread 'main' panicked at 'failed to start /usr/libexec/xdg-desktop-portal-cosmic': src/main.rs:405
> ```
> 
> Full Log

I believe this line needs to reference the full bin path, not just the package path:
https://github.com/NixOS/nixpkgs/blob/7d758e356c089b84f66e213eefc4b34d9f25c0c3/pkgs/by-name/co/cosmic-session/package.nix#L56

The [upstream flake](https://github.com/pop-os/cosmic-session/blob/master_jammy/flake.nix#L52) uses `/run/current-system/sw/bin/xdg-desktop-portal-cosmic` instead of `${xdg-desktop-portal-cosmic}/bin/xdg-desktop-portal-cosmic`. I'm not sure which one we want to use
