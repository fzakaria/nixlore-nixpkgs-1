From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tailscale-derper: init
Date: Wed, 02 Oct 2024 14:10:09 +0000
Message-ID: <306533.rc1784603462@nixpkgs.nixlore.dev>
In-Reply-To: <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
References: <306533@nixpkgs.nixlore.dev> <306533.patch.d82d6897163d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306533#discussion_r1784603462
X-GitHub-Login: h7x4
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

I don't know this service too well, just asking to verify that it is necessary to expose both `443` and `cfg.port` when `443` seems to reverse proxy to `cfg.port`. Is it a case of using http as an alternative entrypoint when `cfg.port` doesn't work?
