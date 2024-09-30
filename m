From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Mon, 30 Sep 2024 15:56:32 +0000
Message-ID: <344925.rc1781388228@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1781378313@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1781378313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1781388228
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -60,6 +64,7 @@ let
>          # This is only to speedup test, it isn't time racing. Service is set to autorestart always,
>          # default 60sec is fine for real system, but is too much for a test
>          systemd.services.postgresql-wal-receiver-main.serviceConfig.RestartSec = lib.mkForce 5;
> +        systemd.services.postgresql.serviceConfig.ReadWritePaths = [ "/var/cache/wals" ];

People (myself included) sometimes use tests as configuration examples and I basically didn't want to suggest to just turn `PrivateTmp` off.

Yes, there are a lot of tests writing secrets into the store (with a warning in a comment right next to that), but I figured that this is a non-trivial thing if you're not used to these hardening and systemd things, so I decided to go the full route by creating some kind of "exchange" directory. I'm fine with better naming suggestions btw.

Anyways, if everyone else prefers the simpler route, I'm fine with changing it to that.
