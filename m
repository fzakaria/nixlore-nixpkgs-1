From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Feb 2025 22:43:28 +0000
Message-ID: <374647.rc1958831373@nixpkgs.nixlore.dev>
In-Reply-To: <374647.rc1958743223@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.rc1958743223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1958831373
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

IMO the username should not have a default but should instead be supplied to the application explicitly. Most applications I've dealt with also require you to pass the specific directories via cli args or env variables, or at least allow the defaults to be overwritten that way. If you only need a state directory, assuming the current working directory as the state directory is also a good thing to do without requiring any configuration.

But none of this is a big issue really, relying on hardcoded values just takes away some flexibility from the user/system running the software. For example we don't usually use dotted notation like `dev.firezone.client` for state directories in systemd, but instead would use `firezone-client-ipc` in line with systemd service names to make it clear what this belongs to.

Any hardcoded directory also makes it impossible to run multiple instances on the same machine, which I would have liked to allow for clients, so i can have two distinct Firezone VPNs active at the same time - (e.g. one at my own home, one at my parents). As your coworker pointed out in https://github.com/firezone/firezone/pull/8042 there are some other internal design decisions which prevent using multiple clients at the same time right now, so this probably isn't a good example in this case.
