From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Fri, 29 Mar 2024 15:22:15 +0000
Message-ID: <296718.rc1544617697@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540150720@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540150720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1544617697
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.mautrix-meta;
> +  fullDataDir = "/var/lib/${cfg.dataDir}";
> +  relativeDataDir = cfg.dataDir;
> +  pkg = cfg.package;
> +  registrationFile = "${fullDataDir}/meta-registration.yaml";

Could you please provide an example on how to put in as_token, hs_token without putting them to the nix store when mautrix-facebook approach is used? I've been playing with this more, and feeling like this registration generation is not really the way to go and that mautrix-facebook approach could be better.
