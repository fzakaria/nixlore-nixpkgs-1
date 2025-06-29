From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/corteza: init, nixosTests.corteza: init
Date: Sun, 29 Jun 2025 08:32:40 +0000
Message-ID: <420428.rc2173649582@nixpkgs.nixlore.dev>
In-Reply-To: <420428.rc2171419918@nixpkgs.nixlore.dev>
References: <420428@nixpkgs.nixlore.dev> <420428.rc2171419918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420428#discussion_r2173649582
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/corteza.nix b/nixos/tests/corteza.nix
> @@ -0,0 +1,49 @@
> [...]
> +      };
> +
> +      systemd.services.corteza = {
> +        requires = [ "postgresql.service" ];
> +        after = [ "postgresql.service" ];
> +      };
> +
> +      services.postgresql = {

Somehow I forgot that the service have a default SQLite database, so the user won't need to configure one to try out and we can just have a evaluation warning saying that for serious usage a persistent database needs to be configured.

Also PostrgeSQL is tricky to setup as Corteza doesn't seem to support using it over socket connection so we would still want user to set a password and set that in DSN which won't really make it much more convenient.

What do you think?
