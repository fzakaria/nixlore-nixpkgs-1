From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanboard: init at 1.2.42
Date: Mon, 02 Dec 2024 19:44:05 +0000
Message-ID: <357229.rc1866513322@nixpkgs.nixlore.dev>
In-Reply-To: <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
References: <357229@nixpkgs.nixlore.dev> <357229.patch.5401412c3a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357229#discussion_r1866513322
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
> @@ -0,0 +1,158 @@
> [...]
> +        "listen.owner" = "nginx";
> +        "catch_workers_output" = true;
> +        "pm.max_children" = "32";
> +        "pm.start_servers" = "2";
> +        "pm.min_spare_servers" = "2";
> +        "pm.max_spare_servers" = "4";
> +        "pm.max_requests" = "500";
> +      };

I believe i mentioned this before but it wasn't properly addressed

Using `default` in this way makes it so if i set

```nix
{
  services.kanboard = {
    phpfpm.settings = { foo = "bar"; };
  };
}
```

`cfg.phpfpm.settings` will evaluate to only `{ foo = "bar"; }`, rather than retaining any of the other variables set here (which I believe is the intention here). We should be doing the same thing as the `services.nginx.virtualHosts` definition and `cfg.nginx` -- i.e.,

```nix
{
  services.phpfpm.pools.kanboard = {
    settings = lib.mkMerge [
      {
        "pm" = "dynamic";
        # ...
      }
      cfg.phpfpm.settings
    ];
  };
}
```

as that will allow for keeping these default values unless overridden
