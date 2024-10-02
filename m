From: "dpc" <dpc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fedimintd: init services
Date: Wed, 02 Oct 2024 02:28:30 +0000
Message-ID: <322815.rc1783769996@nixpkgs.nixlore.dev>
In-Reply-To: <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
References: <322815@nixpkgs.nixlore.dev> <322815.patch.ba727987d4a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322815#discussion_r1783769996
X-GitHub-Login: dpc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fedimintd.nix b/nixos/modules/services/networking/fedimintd.nix
> @@ -0,0 +1,363 @@
> [...]
> +              Wether to configure nginx for fedimintd
> +            '';
> +          };
> +          config = mkOption {
> +            type = types.submodule (
> +              recursiveUpdate (import ../web-servers/nginx/vhost-options.nix { inherit config lib; }) {
> +                options.serverName = {
> +                  default = "fedimintd-${name}";

This needs to be the fqdn
