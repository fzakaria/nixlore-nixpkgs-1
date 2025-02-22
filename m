From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/systemd-resolved: add mDNS support option, open firewall
Date: Sat, 22 Feb 2025 14:27:32 +0000
Message-ID: <383973.rc1966524340@nixpkgs.nixlore.dev>
In-Reply-To: <383973.rc1965769616@nixpkgs.nixlore.dev>
References: <383973@nixpkgs.nixlore.dev> <383973.rc1965769616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383973#discussion_r1966524340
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

Looks like this suggestion was partially incorrect, pushed a fix.
