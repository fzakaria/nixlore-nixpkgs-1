From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/spacetimedb: init module
Date: Mon, 28 Jul 2025 17:46:47 +0000
Message-ID: <393205.rc2237432515@nixpkgs.nixlore.dev>
In-Reply-To: <393205.patch.bc447f2c701b@nixpkgs.nixlore.dev>
References: <393205@nixpkgs.nixlore.dev> <393205.patch.bc447f2c701b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393205#discussion_r2237432515
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/spacetimedb.nix b/nixos/modules/services/databases/spacetimedb.nix
> @@ -0,0 +1,256 @@
> [...]
> +      default = "spacetimedb";
> +      description = "The group to run SpacetimeDB as";
> +    };
> +
> +    rootDir = lib.mkOption {
> +      type = lib.types.str;
> +      default = "/var/lib/spacetime";
> +      description = "The root directory for SpacetimeDB";

```suggestion
      description = "The user to run SpacetimeDB as.";
    };

    group = lib.mkOption {
      type = lib.types.str;
      default = "spacetimedb";
      description = "The group to run SpacetimeDB as.";
    };

    rootDir = lib.mkOption {
      type = lib.types.str;
      default = "/var/lib/spacetime";
      description = "The root directory for SpacetimeDB.";
```
