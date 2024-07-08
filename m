From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 08 Jul 2024 18:09:19 +0000
Message-ID: <324127.rc1669068895@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1669009858@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1669009858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1669068895
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -0,0 +1,247 @@
> [...]
> +    RestrictRealtime = true;
> +    RestrictSUIDSGID = true;
> +  };
> +  inherit (lib) types mkIf mkOption mkEnableOption;
> +in {
> +  options.services.immich = {
> +    enable = mkEnableOption "Immich";
> +    package = lib.mkPackageOption pkgs "immich" {};

How so? Maybe not now, but in the future there might be people using the module from stable and the package from unstable. It's also possible that someone might want to apply a patch to the package.
I know this can be done through overlays, but why remove the flexibility?

(am I missing something?)
