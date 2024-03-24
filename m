From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Sun, 24 Mar 2024 22:40:33 +0000
Message-ID: <298737.rc1536927449@nixpkgs.nixlore.dev>
In-Reply-To: <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.patch.99e488e2df09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1536927449
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/scion/freestanding-deployment/default.nix b/nixos/tests/scion/freestanding-deployment/default.nix
> @@ -0,0 +1,168 @@
> [...]
> +        useDHCP = false;
> +      };
> +      systemd.network.networks."01-eth1" = {
> +        name = "eth1";
> +        networkConfig.Address = "192.168.1.${toString hostId}/24";
> +      };
> +      environment.etc = {
> +        "scion/topology.json".source = ./topology${toString hostId}.json;

We could generate these files on the fly, but I think this is reasonable for now
