From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 12:56:19 +0000
Message-ID: <398587.rc2044467319@nixpkgs.nixlore.dev>
In-Reply-To: <398587.rc2044388917@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.rc2044388917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044467319
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
> @@ -322,50 +322,54 @@ in
> [...]
> -  config = lib.mkIf (cfg.enable && config.networking.nftables.enable == false) {
> -
> -    assertions = [
> -      # This is approximately "checkReversePath -> kernelHasRPFilter",
> -      # but the checkReversePath option can include non-boolean
> -      # values.
> +  config =
> +    lib.mkIf (cfg.enable && config.networking.nftables.enable == false && cfg.firewalld.enable == false)

This cannot break current configuration as long as `services.firewalld.enable` is set, but that's a new option, so it would be fine.
