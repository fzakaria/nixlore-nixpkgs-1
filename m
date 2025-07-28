From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spacetimedb: init module
Date: Mon, 28 Jul 2025 17:41:11 +0000
Message-ID: <393205.rc2237416313@nixpkgs.nixlore.dev>
In-Reply-To: <393205.patch.bc447f2c701b@nixpkgs.nixlore.dev>
References: <393205@nixpkgs.nixlore.dev> <393205.patch.bc447f2c701b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393205#discussion_r2237416313
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/spacetimedb.nix b/nixos/modules/services/databases/spacetimedb.nix
> @@ -0,0 +1,256 @@
> [...]
> +    };
> +
> +    openFirewall = lib.mkOption {
> +      type = lib.types.bool;
> +      default = false;
> +      description = "Whether to open the firewall for the port in {option}`services.spacetimedb.server.port`.";
> +
> +    };

```suggestion
openFirewall = lib.mkEnableOption "" // {
  description = "Whether to open the firewall for the SpacetimeDB server.";
};
```
