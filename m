From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Mon, 30 Sep 2024 15:49:24 +0000
Message-ID: <344925.rc1781378313@nixpkgs.nixlore.dev>
In-Reply-To: <344925.patch.f800d8e42b97@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.patch.f800d8e42b97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1781378313
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -60,6 +64,7 @@ let
>          # This is only to speedup test, it isn't time racing. Service is set to autorestart always,
>          # default 60sec is fine for real system, but is too much for a test
>          systemd.services.postgresql-wal-receiver-main.serviceConfig.RestartSec = lib.mkForce 5;
> +        systemd.services.postgresql.serviceConfig.ReadWritePaths = [ "/var/cache/wals" ];

Can you not just override `PrivateTmp = false` here for this test only?

Seems odd to me to create an effectively temporary directory somewhere else just to go around this.
