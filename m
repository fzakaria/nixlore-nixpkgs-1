From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloudflare-warp: init module
Date: Sat, 22 Jun 2024 09:41:54 +0000
Message-ID: <321142.rc1649620115@nixpkgs.nixlore.dev>
In-Reply-To: <321142.patch.7b32ea9abbe7@nixpkgs.nixlore.dev>
References: <321142@nixpkgs.nixlore.dev> <321142.patch.7b32ea9abbe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321142#discussion_r1649620115
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
> @@ -0,0 +1,96 @@
> [...]
> +      description = ''
> +        The UDP port to open in the firewall. Warp uses port 2408 by default, but fallback ports can be used
> +        if that conflicts with another service. See the [firewall documentation](https://developers.cloudflare.com/cloudflare-one/connections/connect-devices/warp/deployment/firewall#warp-udp-ports)
> +        for the pre-configured available fallback ports.
> +      '';
> +    };
> +
> +    openFirewall = mkOption {

This could use `mkEnableOption` I believe. Additionally, it is discouraged to use `with lib;` in the whole module, but rather required functions/components should be called explicitly instead. like `lib.mkOption`.
