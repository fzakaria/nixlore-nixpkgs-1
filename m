From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 12 Mar 2025 03:40:35 +0000
Message-ID: <372170.rc1990499570@nixpkgs.nixlore.dev>
In-Reply-To: <372170.rc1985149946@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.rc1985149946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1990499570
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/system.nix b/nixos/modules/system/service/systemd/system.nix
> @@ -0,0 +1,89 @@
> [...]
> +  # First half of the magic: mix systemd logic into the otherwise abstract services
> +  options = {
> +    system.services = mkOption {
> +      description = ''
> +        A collection of NixOS [modular services](https://nixos.org/manual/nixos/unstable/#modular-services) that are configured as systemd services.
> +      '';
> +      type = types.attrsOf (
> +        types.submoduleWith {

Another concern that also might require it to seperate the Service from the instances is If something needs to be done only once per Service.

For example lets say "ghostunnel" doesnt only set systemd services. But also Firewall Ports or User groups. (Which are lists)

Setting those multiple times on each instance is not good enough. Because we need to 'merge/fold' those together and there is no generic logic for when to deduplictate config that refers 1 to 1 to a Service and not to the instance.
