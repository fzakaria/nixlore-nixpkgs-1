From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orthanc: init at 1.12.6, nixos/orthanc: init
Date: Fri, 14 Mar 2025 13:35:59 +0000
Message-ID: <385329.rc1995595913@nixpkgs.nixlore.dev>
In-Reply-To: <385329.rc1995546443@nixpkgs.nixlore.dev>
References: <385329@nixpkgs.nixlore.dev> <385329.rc1995546443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385329#discussion_r1995595913
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/orthanc.nix b/nixos/modules/services/misc/orthanc.nix
> @@ -0,0 +1,133 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +
> +      environment = cfg.environment;
> +
> +      serviceConfig =
> +        let
> +          config-json = settingsFormat.generate "orthanc-config.json" (opt.settings.default // cfg.settings);

Fixed, nice stuff :) thank you !
