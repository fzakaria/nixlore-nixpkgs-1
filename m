From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Mon, 08 Jul 2024 19:04:52 +0000
Message-ID: <324127.rc1669141547@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1669009858@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1669009858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1669141547
X-GitHub-Login: dotlambda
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

> why remove the flexibility?

I'm in favor of as few options as possible but it's fine if you really want it.
