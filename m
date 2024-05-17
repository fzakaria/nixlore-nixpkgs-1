From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 17 May 2024 15:58:14 +0000
Message-ID: <287236.rc1605236589@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1605236589
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,513 @@
> [...]
> -              wantedBy = [ "multi-user.target" ];
> +      systemd.services = toClientAttrs (client: nameValuePair client.name {
> +        description = "A WireGuard-based mesh network that connects your devices into a single private network";
> 
> -              path = with pkgs; [ openresolv ];
> +        documentation = [ "https://netbird.io/docs/" ];
> 
> -              inherit environment;

This should be added again, currently the environment is not passed to the service at all. So most of the default settings will have no effect. (the exports from the preStart scripts don't automatically pass along to the main service)
