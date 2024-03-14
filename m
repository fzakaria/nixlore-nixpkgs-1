From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Thu, 14 Mar 2024 14:34:49 +0000
Message-ID: <287236.rc1524991280@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1506213211@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1506213211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1524991280
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,496 @@
> [...]
> -      systemd.services =
> -        mapAttrs'
> -          (
> -            name:
> -            { environment, stateDir, ... }:
> -            nameValuePair "netbird-${name}" {
> -              description = "A WireGuard-based mesh network that connects your devices into a single private network";
> +      environment.etc = toClientAttrs (client: nameValuePair "${client.name}/config.d/50-nixos.json" {

It's fine to add a workaround until the issue is fixed but I don't think it's a good idea to advertise ways of configuration which are not supported by upstream
