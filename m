From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Thu, 03 Oct 2024 17:13:00 +0000
Message-ID: <306533.rc1786575416@nixpkgs.nixlore.dev>
In-Reply-To: <306533.rc1784603462@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev> <306533.rc1784603462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#discussion_r1786575416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale-derper.nix b/nixos/modules/services/networking/tailscale-derper.nix
> @@ -0,0 +1,130 @@
> [...]
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    networking.firewall = lib.mkIf cfg.openFirewall {
> +      allowedTCPPorts = [ 80 ];
> +      allowedUDPPorts = [
> +        443
> +        cfg.port

see https://tailscale.com/kb/1118/custom-derp-servers#required-ports

actually the tls port is also configurable but it best works when used with our nginx which by defaults uses 443.

Port 80 is hardcoded though.
