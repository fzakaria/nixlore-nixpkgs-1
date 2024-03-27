From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 13:34:24 +0000
Message-ID: <296718.rc1541126018@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540150720@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540150720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1541126018
X-GitHub-Login: kevincox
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

Yeah, I guess with standard NixOS the other approach isn't very easy as there is no way to get data out other than the Nix store. Maybe this generated approach is best for now. However we do need some solution to the permission issue. Maybe just explicitly changing the permissions on the file is fine for now. Or creating a separate directory to contain this file and make it owned by a group that has both the matrix server and the bridge? Maybe it would also be best to split this into a separate systemd unit. That way both the bridge and homeserver can depend on the registration generation, then the homeserver can start, then the bridge proper can depend on the homeserver.
