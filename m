From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 18 Feb 2025 01:54:42 +0000
Message-ID: <374647.rc1958956167@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958743223@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958743223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958956167
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/headless-client.nix b/nixos/modules/services/networking/firezone/headless-client.nix
> @@ -0,0 +1,148 @@
> [...]
> +        Type = "exec";
> +        LoadCredential = [ "firezone-token:${cfg.tokenFile}" ];
> +
> +        DeviceAllow = "/dev/net/tun";
> +        AmbientCapabilities = [ "CAP_NET_ADMIN" ];
> +        CapabilityBoundingSet = [ "CAP_NET_ADMIN" ];
> +
> +        # Hardcoded values in the client :(

> other than the naming (which is pretty minor) I don't see any actual issue here.

Oh I totally agree, I did not want to insinuate that there's a problem. It's just a bit easier to maintain for me in general if there are no hardcoded users/directories.

> just make two different sites and deploy a Gateway in each

Maybe the example wasn't too good, what I really meant was: What do I do if I don't control both server instances? Imagine the following, I use Firezone (hosted on my own infra) to get access to my self hosted services. My friend also host's a Firezone VPN on their infra for their services, and I have access to some of them. Now I can't simultaneously use my services and their services.

You can replace friend by employer or any other entity which also hosts services that I want to have access to, while using my phone/PC.
