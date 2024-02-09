From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add localNetworkGameTransfers.openFirewall option
Date: Fri, 09 Feb 2024 02:24:53 +0000
Message-ID: <285627.rc1483800037@nixpkgs.nixlore.dev>
In-Reply-To: <285627.rc1477121437@nixpkgs.nixlore.dev>
References: <285627@nixpkgs.nixlore.dev> <285627.rc1477121437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285627#discussion_r1483800037
X-GitHub-Login: opl-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -148,6 +156,11 @@ in {
>          allowedTCPPorts = [ 27015 ]; # SRCDS Rcon port
>          allowedUDPPorts = [ 27015 ]; # Gameplay traffic
>        })
> +

We could limit Remote Play ports, obviously assuming it doesn't use those to stream the data and break. I haven't looked into how it works though, and that might be better left for another PR anyway. :P I'd hope they had a reason for listing the other ports as being used by Remote Play though.

I have a mild hunch that since local network transfers use discovery infrastructure used by Remote Play, they might've blindly copied all UDP ports used by Remote Play without fully understanding what they're used for, but that might not be giving them enough credit.

I'm also wondering what ports the Steam process keeps open depending on which features are enabled in the settings. It might be a useful clue.
