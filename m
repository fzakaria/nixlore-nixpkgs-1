From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 13 Apr 2025 05:56:04 +0000
Message-ID: <385145.rc2040937730@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r2040937730
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,205 @@
> [...]
> +    services.opencloud = {
> +      enable = lib.mkEnableOption "OpenCloud";
> +
> +      package = lib.mkPackageOption pkgs "opencloud" { };
> +      webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] { };
> +      idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] { };
> +
> +      configDir = lib.mkOption {

We should rather have a freeform `settings` option that is converted to YAML and written to `opencloud.yaml`. See https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md
