From: "nullcubee" <nullcubee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sat, 03 May 2025 07:59:11 +0000
Message-ID: <329496.rc2072345781@nixpkgs.nixlore.dev>
In-Reply-To: <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev> <329496.patch.4779750bba10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#discussion_r2072345781
X-GitHub-Login: nullcubee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/lemurs.nix b/nixos/modules/services/display-managers/lemurs.nix
> @@ -0,0 +1,118 @@
> [...]
> +            tty = lib.mkDefault cfg.vt;
> +            system_shell = lib.mkDefault "${pkgs.bash}/bin/bash";
> +            initial_path = lib.mkDefault "/run/current-system/sw/bin";
> +            x11 = {
> +              xauth_path = lib.mkDefault "${pkgs.xorg.xauth}/bin/xauth";
> +              xserver_path = lib.mkDefault "${pkgs.xorg.xorgserver}/bin/X";
> +              xsessions_path = lib.mkDefault "${sessionData}/share/xsessions";
> +              xsetup_path = lib.mkDefault "${config.services.displayManager.sessionData.wrapper}";

Realized the quotes probably aren't necessary
```suggestion
              xsetup_path = lib.mkDefault config.services.displayManager.sessionData.wrapper;
```
