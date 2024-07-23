From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] todesk: init at 4.7.2.0
Date: Tue, 23 Jul 2024 08:32:23 +0000
Message-ID: <310474.rc1687655356@nixpkgs.nixlore.dev>
In-Reply-To: <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
References: <310474@nixpkgs.nixlore.dev> <310474.patch.1c77c14c21d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310474#discussion_r1687655356
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/todesk.nix b/nixos/modules/services/monitoring/todesk.nix
> @@ -0,0 +1,43 @@
> [...]
> +      requires = [ "dbus.service" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        Environment = "LIBVA_DRIVER_NAME=iHD LIBVA_DRIVERS_PATH=${pkgs.todesk}/opt/todesk/bin";
> +        ExecStart = "${pkgs.todesk}/opt/todesk/bin/ToDeskService-Wrap";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -SIGINT $MAINPID";
> +        Restart = "on-failure";
> +        User = "root";

Why does this service need to run as root? Can this not run as `DynamicUser`?
