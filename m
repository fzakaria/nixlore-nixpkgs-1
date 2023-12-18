From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-firewall-tool: add nftables support
Date: Mon, 18 Dec 2023 05:39:33 +0000
Message-ID: <275126.rc1429525138@nixpkgs.nixlore.dev>
In-Reply-To: <275126.patch.95ad7433744c@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev> <275126.patch.95ad7433744c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126#discussion_r1429525138
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -49,7 +57,7 @@ in
>  
>    };
>  
> -  config = mkIf (cfg.enable && config.networking.nftables.enable) {
> +  config = lib.mkIf (cfg.enable && config.networking.nftables.enable) {

If functions are used often, the usual pattern is to `inherit` them from `lib` in the `let` block. I.e.

```Nix
let
  inherit (lib) mkIf;
in

{
  config = mkIf true { };
}
