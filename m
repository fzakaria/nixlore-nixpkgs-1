From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dublin-traceroute: init at 2023.04.12
Date: Wed, 18 Oct 2023 02:29:26 +0000
Message-ID: <261704.rc1363033458@nixpkgs.nixlore.dev>
In-Reply-To: <261704.patch.070bcf9da438@nixpkgs.nixlore.dev>
References: <261704@nixpkgs.nixlore.dev> <261704.patch.070bcf9da438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261704#discussion_r1363033458
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/dublin-traceroute.nix b/nixos/tests/dublin-traceroute.nix
> @@ -0,0 +1,62 @@
> [...]
> +    };
> +
> +    nodes.client = { pkgs, nodes, ... }: {
> +      imports = [ ./common/user-account.nix ];
> +      virtualisation.vlans = [ 1 ];
> +
> +      networking.defaultGateway =
> +        (pkgs.lib.head nodes.router.networking.interfaces.eth2.ipv4.addresses).address;

```suggestion
        (builtins.head nodes.router.networking.interfaces.eth2.ipv4.addresses).address;
```
