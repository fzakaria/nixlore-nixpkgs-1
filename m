From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 19:09:20 +0000
Message-ID: <296718.rc1545787271@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545684977@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545684977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545787271
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,489 @@
> [...]
> +            SystemCallFilter = [ "@system-service" "@chown" ];
> +            CapabilityBoundingSet = [ "CAP_CHOWN" ];
> +
> +            ProtectSystem = "strict";
> +            ProtectHome = true;
> +
> +            StateDirectory = cfg.dataDir;
> +            ReadWritePaths = fullDataDir cfg;

I don't know how I have forgotten about this, added `EnvironmentFile` to registration service.
