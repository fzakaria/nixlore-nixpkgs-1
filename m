From: "treyfortmuller" <treyfortmuller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cloudflare-warp: init module
Date: Thu, 20 Jun 2024 01:37:33 +0000
Message-ID: <321142.rc1646818057@nixpkgs.nixlore.dev>
In-Reply-To: <321142.patch.7b32ea9abbe7@nixpkgs.nixlore.dev>
References: <321142@nixpkgs.nixlore.dev> <321142.patch.7b32ea9abbe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321142#discussion_r1646818057
X-GitHub-Login: treyfortmuller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cloudflare-warp.nix b/nixos/modules/services/networking/cloudflare-warp.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        Open the `udpPort` port in the firewall.
> +      '';
> +    };

Probably against best-practice to open ports on the firewall by default. Another option might be to leave this default-false, and then add an eval-time warning against none of the fallback ports being allowed in the firewall config.

From the [docs](https://developers.cloudflare.com/cloudflare-one/connections/connect-devices/warp/deployment/firewall#warp-udp-ports):

> WARP utilizes UDP for all of its communications. By default, the UDP port required for WARP is UDP 2408. WARP can fallback to UDP 500, UDP 1701, or UDP 4500.
