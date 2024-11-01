From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opnborg: init module
Date: Fri, 01 Nov 2024 02:42:54 +0000
Message-ID: <351630.rc1825368344@nixpkgs.nixlore.dev>
In-Reply-To: <351630.rc1824778787@nixpkgs.nixlore.dev>
References: <351630@nixpkgs.nixlore.dev> <351630.rc1824778787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351630#discussion_r1825368344
X-GitHub-Login: paepckehh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/opnborg.nix b/nixos/modules/services/monitoring/opnborg.nix
> @@ -0,0 +1,104 @@
> [...]
> +let
> +  cfg = config.services.opnborg;
> +in
> +{
> +  options.services.opnborg = {
> +    enable = mkEnableOption "opnborg";
> +
> +    user = mkOption {

I may need some guidance how to solve the following conflict:

- The application clearly needs a fixed reliable deterministic gid/guid to store/backup/restore the appliances config data (/var/lib/) that contain secrets (keys,...)

- The appliance (open source firewall / infrastructure / cluster) audience is rather small, so reserve a systemuser deterministic uid/gid below 399 via nixos/modules/misc/ids.nix tight address space might be not justified !?

Maybe my updated commit/proposal (fully verified & end-to-end tested) could be a common ground till [rfc0052](https://github.com/NixOS/rfcs/blob/master/rfcs/0052-dynamic-ids.md) makes more official headroom?
