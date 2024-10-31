From: "paepckehh" <paepckehh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/opnborg: init module
Date: Thu, 31 Oct 2024 16:55:48 +0000
Message-ID: <351630.rc1824834375@nixpkgs.nixlore.dev>
In-Reply-To: <351630.rc1824778787@nixpkgs.nixlore.dev>
References: <351630@nixpkgs.nixlore.dev> <351630.rc1824778787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351630#discussion_r1824834375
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

The backup data from the appliances contain sensitive information. 

Having a dedicated user as owner might help develop individual firewall / security concepts if needed. 

When this is a blocking point, I can remove the user. Its no hard requirement within the application itself.
