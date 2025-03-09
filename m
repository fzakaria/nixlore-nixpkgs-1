From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 1.1.0
Date: Sun, 09 Mar 2025 14:49:48 +0000
Message-ID: <385145.rc1986342453@nixpkgs.nixlore.dev>
In-Reply-To: <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
References: <385145@nixpkgs.nixlore.dev> <385145.patch.d940cca86b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385145#discussion_r1986342453
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,212 @@
> [...]
> +      package = lib.mkPackageOption pkgs "opencloud" { };
> +      webPackage = lib.mkPackageOption pkgs [ "opencloud" "web" ] { };
> +      idpWebPackage = lib.mkPackageOption pkgs [ "opencloud" "idp-web" ] { };
> +
> +      configDir = lib.mkOption {
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/var/lib/opencloud/config";

This contradicts the above doc as there it was /etc/opencloud/config
