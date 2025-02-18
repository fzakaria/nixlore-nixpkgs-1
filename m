From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 18 Feb 2025 08:09:03 +0000
Message-ID: <374647.rc1959247619@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958743223@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958743223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1959247619
X-GitHub-Login: thomaseizinger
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

> Maybe the example wasn't too good, what I really meant was: What do I do if I don't control both server instances?

The short answer is: You don't use Firezone for such use-cases :)
To quote our README:

> Firezone is not a tool to create [...] mesh networks.

The decentralised nature (no single server backend) of what you are describing sounds more like that though.

There are multiple issues with multi-tenancy that are very unclear in how they would need to be solved. To name a few: overlapping CIDR resources, upstream DNS servers, Internet Resource, which relay infrastructure to use? etc
