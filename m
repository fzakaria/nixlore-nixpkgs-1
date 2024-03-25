From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] redmine: Rework module and update package
Date: Mon, 25 Mar 2024 14:38:10 +0000
Message-ID: <298740.rc1537702925@nixpkgs.nixlore.dev>
In-Reply-To: <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
References: <298740@nixpkgs.nixlore.dev> <298740.patch.ddd15dc2d92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298740#discussion_r1537702925
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -10,16 +10,22 @@ let
> [...]
> +    production = {
> +      adapter = cfg.database.type;
> +      database = if cfg.database.type == "sqlite3" then "${cfg.stateDir}/database.sqlite3" else cfg.database.name;
> +    } // optionalAttrs (cfg.database.type != "sqlite3") {
> +      host = if (cfg.database.type == "postgresql" && cfg.database.socket != null) then cfg.database.socket else cfg.database.host;
> +      port = cfg.database.port;
> +      username = cfg.database.user;
> +    } // optionalAttrs (cfg.database.type != "sqlite3" && cfg.database.passwordFile != null) {

The preStart script that replaces `#dbpass#` with the content of the passwordFile has a different condition (it only checks that the file is not null but not the database type). I suggest using the same check in both places.
