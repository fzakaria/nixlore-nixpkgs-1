From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 29 Mar 2024 16:46:01 +0000
Message-ID: <287236.rc1544686532@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1544686532
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,516 @@
> [...]
> +          interface = mkDefault "wt0";
> +          hardened = mkDefault false;
> +        };
> 
> -    (mkIf (cfg.tunnels != { }) {
> -      boot.extraModulePackages = optional (versionOlder kernel.kernel.version "5.6") kernel.wireguard;
> +        environment.systemPackages = [
> +          (pkgs.runCommand "${client.wrapper}-as-default" { } ''

```suggestion
          (pkgs.runCommand "${name}-as-default" { } ''
```

Otherwise we'll get weird paths like `/nix/store/x0b6rd68r5d2z075i8yl3rpmsapsr6v8--nix-store-ia8f00xq8ywm0mpncphly51fvg3hfcdp-netbird-0.26.3-wrapper-wt0-as-default/bin/netbird`
