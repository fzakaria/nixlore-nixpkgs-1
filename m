From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Fri, 21 Feb 2025 16:06:19 +0000
Message-ID: <383973.rc1965769616@nixpkgs.nixlore.dev>
In-Reply-To: <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.patch.131cf6579d08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r1965769616
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -214,6 +269,21 @@ in
> [...]
> +          (mkIf (mkZeroConf cfg.mdns) {
> +            allowedUDPPorts = [ 5353 ];
> +          })
> +
> +          (mkIf (mkZeroConfDeprecated cfg.llmnr) {
> +            allowedUDPPorts = [ 5355 ];
> +          })
> +        ];

This can be simplified a bunch:
```suggestion
      networking.firewall = let
        fromAttrs = { enable, openFirewall, ... }: enable && openFirewall;
      in [ {
        allowedUDPPorts =
          (lib.optional (fromAttrs cfg.mdns) 5353)
          ++ (lib.optional (lib.isAttrs cfg.llmnr && fromAttrs cfg.llmnr) 5355);
      } ];
```
