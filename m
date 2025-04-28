From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_movim:_0.30_=E2=86=92_0.30.1;_{movim,nixos.movi?= =?utf-8?q?m}:_mysql_=E2=86=92_mariadb?=
Date: Mon, 28 Apr 2025 05:23:55 +0000
Message-ID: <401596.rc2062906759@nixpkgs.nixlore.dev>
In-Reply-To: <401596.rc2062729811@nixpkgs.nixlore.dev>
References: <401596@nixpkgs.nixlore.dev> <401596.rc2062729811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401596#discussion_r2062906759
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -621,7 +621,7 @@ in
>              DB_DRIVER =
>                {
>                  "postgresql" = "pgsql";
> -                "mysql" = "mysql";
> +                "mariadb" = "mysql";

I can understand why you are confused—I had to double-check myself several times. There are two important things to know:

1. In PHP land, `mysqli` is used an an abstraction over the MySQL-likes, but Movim uses some features that don’t work in MySQL.

   > MariaDB 10.2 or higher with `utf8mb4` encoding (necessary for emojis 😃 support) AND `utf8mb4_bi`n collation.

2. Like PHP, Nix / Linuxes treat MariaDB as a drop-in replacement up to MySQL up to the name of the systemd service, `mysql.service` & NixOS options use [`services.mysql.package`](https://search.nixos.org/options?channel=24.11&show=services.mysql.package&from=0&size=50&sort=relevance&type=packages&query=services.mysql.package) to switch between MySQL vs. MariaDB.

Not yet at this point are they considered too incompatible enough I guess even if the abstraction is confusing & not fully-compatible.
