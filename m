From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keycloak: add themeDevMode feature
Date: Sun, 23 Jun 2024 13:32:32 +0000
Message-ID: <321835.rc1650077056@nixpkgs.nixlore.dev>
In-Reply-To: <321835.patch.2a63d4200ce1@nixpkgs.nixlore.dev>
References: <321835@nixpkgs.nixlore.dev> <321835.patch.2a63d4200ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321835#discussion_r1650077056
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -272,6 +265,25 @@ in
> [...]
> +        enable = mkEnableOption ''
> +          the theme devleopment mode. This is a quite huge performance deficit as caching of themes is disabled.
> +
> +          This requires `services.keycloak.themeDevMode.themeDirPath` to be set.
> +          `service.keycloak.themes` is ignored when this option is true
> +        '';
> +
> +        themesDirPath = mkOption {

Another option: just add a so called: "out of store symlink" to `themes`, without having to change the module.
