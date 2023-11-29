From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos: replace activationScripts 2/x
Date: Wed, 29 Nov 2023 19:10:55 +0000
Message-ID: <267983.rc1409753705@nixpkgs.nixlore.dev>
In-Reply-To: <267983.rc1409637591@nixpkgs.nixlore.dev>
References: <267983@nixpkgs.nixlore.dev> <267983.rc1409637591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267983#discussion_r1409753705
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/trackpoint.nix b/nixos/modules/tasks/trackpoint.nix
> @@ -80,10 +80,14 @@ with lib;
> [...]
> +      systemd.services.trackpoint = {
> +        wantedBy = [ "sysinit.target" ] ;
> +        before = [ "sysinit.target" ] ;
> +        unitConfig.DefaultDependencies = false;
> +        serviceConfig.ExecStart = ''
> +          ${config.systemd.package}/bin/udevadm trigger --attr-match=name="${cfg.device}
>          '';
> +      };

If you have a way of verifying this, I'd be glad to review!
