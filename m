From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: set up sandboxing
Date: Mon, 30 Sep 2024 17:15:47 +0000
Message-ID: <344925.rc1781498207@nixpkgs.nixlore.dev>
In-Reply-To: <344925.rc1781439253@nixpkgs.nixlore.dev>
References: <344925@nixpkgs.nixlore.dev> <344925.rc1781439253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344925#discussion_r1781498207
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -32,6 +32,10 @@ let
>        meta.maintainers = with lib.maintainers; [ pacien ];
>  
>        nodes.machine = { ... }: {
> +        systemd.tmpfiles.rules = [
> +          "d /var/cache/wals 0750 postgres postgres - -"
> +        ];

Thanks for bringing this up.

Personally, I have some reservations about this (will comment in the other PR), but if that's the direction we want to go, then yeah, I can change this.
