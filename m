From: "ferris-qq" <ferris-qq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zapret: added nftables support
Date: Wed, 30 Sep 2026 08:25:20 +0000
Message-ID: <364313.rc4142454630@nixpkgs.nixlore.dev>
In-Reply-To: <364313.patch.977f4abae0a7@nixpkgs.nixlore.dev>
References: <364313@nixpkgs.nixlore.dev> <364313.patch.977f4abae0a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364313#discussion_r4142454630
X-GitHub-Login: ferris-qq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zapret.nix b/nixos/modules/services/networking/zapret.nix
> @@ -191,25 +191,52 @@ in
> [...]
> -      })
> +      (lib.mkIf cfg.configureFirewall (
> +        let
> +          udpPorts = lib.concatStringsSep "," (builtins.map (builtins.replaceStrings [":"] ["-"]) cfg.udpPorts);
> +        in
> +        lib.mkMerge [
> +          (lib.mkIf config.networking.nftables.enable {
> +            networking.nftables.tables.zapret = {

```suggestion
            networking.nftables.tables.zapret = {
              family = "inet";
```
Without it the table can't be evaluated: ``The option `networking.nftables.tables.zapret.family' was accessed but has no value defined``. `inet` covers IPv4 and IPv6, like `ip46tables` in the iptables branch.
