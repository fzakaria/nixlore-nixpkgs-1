From: "YarekTyshchenko" <YarekTyshchenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cato-client: init at 5.2.1.1, nixos/cato-client: init
Date: Thu, 14 Nov 2024 18:40:54 +0000
Message-ID: <339533.rc1842729064@nixpkgs.nixlore.dev>
In-Reply-To: <339533.rc1842564762@nixpkgs.nixlore.dev>
References: <339533@nixpkgs.nixlore.dev> <339533.rc1842564762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339533#discussion_r1842729064
X-GitHub-Login: YarekTyshchenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cato-client.nix b/nixos/modules/services/networking/cato-client.nix
> @@ -0,0 +1,48 @@
> [...]
> +      enable = true;
> +      description = "Cato Networks Linux client - connects tunnel to Cato cloud";
> +      after = [ "network.target" ];
> +
> +      serviceConfig = {
> +        Type = "simple";
> +        #User = "cato-client";
> +        User = "root";

        # Cato client seems to do the following:
        # - Look in each user's ~/.cato/ for configuration and keys
        # - Write to /var/log/cato-client.log
        # - Create and use sockets /var/run/cato-sdp.i, /var/run/cato-sdp.o
        # - Read and Write to /opt/cato/ for runtime settings
        # - Read /etc/systemd/resolved.conf (but fine if fails)
        # - Restart systemd-resolved (also fine if doesn't exist)

I'm really not sure how best to limit its access, though it concerns me that it has basically unfettered access to my entire system :(
I'm in the process of trying various options, and see which break functionality. I think the biggest problem is the `~/.cato/` dir
