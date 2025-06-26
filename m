From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/netbird: robustness improvements
Date: Thu, 26 Jun 2025 11:59:49 +0000
Message-ID: <420183.rc2168897653@nixpkgs.nixlore.dev>
In-Reply-To: <420183.patch.17c0c3293d09@nixpkgs.nixlore.dev>
References: <420183@nixpkgs.nixlore.dev> <420183.patch.17c0c3293d09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420183#discussion_r2168897653
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -504,7 +517,14 @@ in
> [...]
>            wantedBy = [ "multi-user.target" ];
>  
> -          path = optional (!config.services.resolved.enable) pkgs.openresolv;
> +          path =
> +            optional (!config.services.resolved.enable) pkgs.openresolv
> +            # useful for `netbird debug` system info gathering
> +            ++ optional config.networking.nftables.enable pkgs.nftables
> +            ++ optionals (!config.networking.nftables.enable) [

```suggestion
            optionals (!config.services.resolved.enable) [pkgs.openresolv]
            # useful for `netbird debug` system info gathering
            ++ optionals config.networking.nftables.enable [pkgs.nftables]
            ++ optionals (!config.networking.nftables.enable) [
```

Optional: same here
