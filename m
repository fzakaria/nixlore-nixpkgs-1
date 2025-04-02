From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Wed, 02 Apr 2025 03:07:53 +0000
Message-ID: <355716.rc2024000777@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2024000777
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,260 @@
> [...]
> +
> +      package = lib.mkPackageOption pkgs "alist" { };
> +
> +      settings = lib.mkOption {
> +        type = lib.types.submodule {
> +          freeformType = settingsFormat.type;
> +          options = {
> +            jwt_secret = lib.mkOption {

alist will generate random number if jwt_secret is not specified in the json config file (equivalently cfg.settings does not have attr jwt_secret). We can set the default value of jwt_secret to null and remove it from the final cfg.settings attribute if jwt_secret==null
