From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Fri, 29 Mar 2024 16:50:18 +0000
Message-ID: <287236.rc1544689300@nixpkgs.nixlore.dev>
In-Reply-To: <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.patch.57cad5cb7274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1544689300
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

It also makes sense to add `lib.hiPrio` to make sure that wrapper gets in the PATH instead of directly added package (the `environment.systemPackages = [ pkgs.netbird-ui ];` case)
