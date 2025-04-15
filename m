From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 12:14:55 +0000
Message-ID: <398587.rc2044388917@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.87882c1e3eb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044388917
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

I still feel like "backend" would be better:

```nix
{
  options.networking.firewall = {
    backend = lib.mkOption {
      type = lib.types.enum [ "iptables" "nftables" "firewalld" ];
      default = if services.firewalld.enable then "firewalld" else if networking.nftables.enable then nftables else "iptables";
      defaultText = ''
        # formatted default above with line break
      '';
    };
  };
}
```

(which doesn't change the current behavior)

This clearly indicates that we are not allowed to use two backends at the same time, and avoids jumping around three conditions.
