From: "opl-" <opl-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add localNetworkGameTransfers.openFirewall option
Date: Thu, 08 Feb 2024 17:32:33 +0000
Message-ID: <285627.rc1483351268@nixpkgs.nixlore.dev>
In-Reply-To: <285627.rc1477121437@nixpkgs.nixlore.dev>
References: <285627@nixpkgs.nixlore.dev> <285627.rc1477121437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285627#discussion_r1483351268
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

I'm not really sure what the convention here is, but my gut is telling me that if less ports need to be open for something to function, then less ports should be open. If the used ports change, this can be updated when they do.

If the convention is to follow documentation, then so be it, but I will note that in this instance the documentation was wrong in two different ways: swapped digits 4 and 7, and missing UDP ports, meaning following the docs as they were wouldn't have made this function.

The only reason I know which ports are used in practice is because I checked; the docs were updated following my question to martino, after I had already made the PR.

As for the patch: I do like splitting LAN discovery into its own section. Makes the overlap more obvious.
