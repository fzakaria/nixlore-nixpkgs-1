From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/scion: init
Date: Mon, 25 Mar 2024 16:21:58 +0000
Message-ID: <298737.rc1537867224@nixpkgs.nixlore.dev>
In-Reply-To: <298737.rc1536927449@nixpkgs.nixlore.dev>
References: <298737@nixpkgs.nixlore.dev> <298737.rc1536927449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298737#discussion_r1537867224
X-GitHub-Login: MatthewCroughan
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

When the services bootstrap their own PKI in a future PR, this VM test will inherit some of that functionality.
