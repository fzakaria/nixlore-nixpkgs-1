From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Tue, 18 Feb 2025 01:14:06 +0000
Message-ID: <374647.rc1958913165@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958743223@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958743223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958913165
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

Okay, other than the naming (which is pretty minor) I don't see any actual issue here. I'd always want them to have defaults to make it easier to run.

> Any hardcoded directory also makes it impossible to run multiple instances on the same machine, which I would have liked to allow for clients, so i can have two distinct Firezone VPNs active at the same time - (e.g. one at my own home, one at my parents). As your coworker pointed out in [firezone/firezone#8042](https://github.com/firezone/firezone/pull/8042) there are some other internal design decisions which prevent using multiple clients at the same time right now, so this probably isn't a good example in this case.

The systemd service manages the actual connectivity and network interface so you won't ever be able to be signed into two different accounts at the same time unless multi-tenancy is built in. Even then, you would most likely only switch between logged-in accounts and not have them both active at the same time.

The point of a ZTNA is that you have fine-granular access to individual resources and deploy your Gateway's wherever those protected resources are. There isn't really any point in having two different backend's you authenticate against. If you have two different networks, just make two different sites and deploy a Gateway in each.

If all you want is a VPN, you might be better off just setting up a manual WireGuard tunnel.
