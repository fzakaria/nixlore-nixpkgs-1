From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openrgb: add startupProfile option to service
Date: Mon, 19 May 2025 14:42:27 +0000
Message-ID: <408517.rc2095876580@nixpkgs.nixlore.dev>
In-Reply-To: <408517.patch.cf47cb7c1043@nixpkgs.nixlore.dev>
References: <408517@nixpkgs.nixlore.dev> <408517.patch.cf47cb7c1043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408517#discussion_r2095876580
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/openrgb.nix b/nixos/modules/services/hardware/openrgb.nix
> @@ -60,7 +65,14 @@ in
>        serviceConfig = {
>          StateDirectory = "OpenRGB";
>          WorkingDirectory = "/var/lib/OpenRGB";
> -        ExecStart = "${cfg.package}/bin/openrgb --server --server-port ${toString cfg.server.port}";
> +        ExecStart =
> +          "${cfg.package}/bin/openrgb --server --server-port ${toString cfg.server.port}"
> +          + (
> +            if builtins.isString cfg.startupProfile then

please use `lib.optionalString` here
