From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Wed, 27 Mar 2024 13:24:49 +0000
Message-ID: <296718.rc1541102375@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540150720@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540150720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1541102375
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

Oh. Since I use conduit, I have not realized there is the problem with permissions, thats a good point. I should test it against that. 

I agree its sort of a workaround for managing secrets. I like it allows either opting into nixops/similar via the config, or via env file where you can avoid that setup, while still keeping secrets not readable to the world. The other approach basically means necessity of using something like nixops, as far as I understand it. 

I am still open to it though.
