From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/orca-slicer: add openFirewall option
Date: Mon, 03 Mar 2025 18:06:59 +0000
Message-ID: <362630.rc1977956441@nixpkgs.nixlore.dev>
In-Reply-To: <362630.patch.1b4571a19cb6@nixpkgs.nixlore.dev>
References: <362630@nixpkgs.nixlore.dev> <362630.patch.1b4571a19cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362630#discussion_r1977956441
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/orca-slicer.nix b/nixos/modules/programs/orca-slicer.nix
> @@ -0,0 +1,38 @@
> [...]
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      extraCommands = ''
> +        iptables -I INPUT -m pkttype --pkt-type multicast -j ACCEPT
> +        iptables -A INPUT -m pkttype --pkt-type multicast -j ACCEPT
> +        iptables -I INPUT -p udp -m udp --match multiport --dports 1990,2021 -j ACCEPT

Can we not use `networking.firewall.allowedTCPPorts` and `networking.firewall.allowedUDPPorts` here instead of running iptables commands? Other `openFirewall` options use that
