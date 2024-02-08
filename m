From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: add localNetworkGameTransfers.openFirewall option
Date: Thu, 08 Feb 2024 23:29:01 +0000
Message-ID: <285627.rc1483703503@nixpkgs.nixlore.dev>
In-Reply-To: <285627.rc1477121437@nixpkgs.nixlore.dev>
References: <285627@nixpkgs.nixlore.dev> <285627.rc1477121437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285627#discussion_r1483703503
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -148,6 +156,11 @@ in {
>          allowedTCPPorts = [ 27015 ]; # SRCDS Rcon port
>          allowedUDPPorts = [ 27015 ]; # Gameplay traffic
>        })
> +

Oh sorry! Yeah I missed your mention of the docs originally being wrong in the PR summary. I was looking into this myself before seeing this PR. I saw the right information in the docs, but didn't realize it was fixed after you reached out 😅.

Yeah that's a good gut reaction. It really doesn't make much sense why they'd need the full range. I assume steam tries to scan it as a fallback in case one of them fails? If a router blocks multicast on one of those ports though, it's not like the other ones would be open.

I was mainly just thinking that since remote play also uses the same UDP port range, it'd be nice to group them together as generic "lan discovery ports". Maybe we should also reduce remote play to only use one UDP port too?
