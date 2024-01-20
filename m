From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/jellyfin: add directory options
Date: Sat, 20 Jan 2024 19:49:07 +0000
Message-ID: <277220.rc1460635646@nixpkgs.nixlore.dev>
In-Reply-To: <277220.rc1460629416@nixpkgs.nixlore.dev>
References: <277220@nixpkgs.nixlore.dev> <277220.rc1460629416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277220#discussion_r1460635646
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/jellyfin.nix b/nixos/modules/services/misc/jellyfin.nix
> @@ -1,109 +1,147 @@
> [...]
> +        wants = [ "network-online.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +
> +        # This is mostly follows: https://github.com/jellyfin/jellyfin/blob/master/fedora/jellyfin.service
> +        # Upstream also disable some hardenings when running in LXC, we do the same with the isContainer option
> +        serviceConfig = {
> +          Type = "simple";
> +          inherit (cfg) user group;

this certainly sounds like what would be causing the issue and explains why  a change that I expected to produce an identical result was actually breaking it..

I'll address and test this soon, thank you!
