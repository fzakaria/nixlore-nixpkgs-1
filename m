From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: don't configure the database if `createDatabase == false`
Date: Tue, 21 Nov 2023 02:43:07 +0000
Message-ID: <268849.rc1399963999@nixpkgs.nixlore.dev>
In-Reply-To: <268849.patch.181453de99b7@nixpkgs.nixlore.dev>
References: <268849@nixpkgs.nixlore.dev> <268849.patch.181453de99b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268849#discussion_r1399963999
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitea.nix b/nixos/modules/services/misc/gitea.nix
> @@ -517,7 +517,7 @@ in
>      systemd.services.gitea = {
>        description = "gitea";
>        after = [ "network.target" ] ++ optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";
> -      requires = optional (cfg.database.createDatabase && usePostgresql) "postgresql.service" ++ optional (cfg.database.createDatabase && useMysql) "mysql.service";
> +      requires = optional usePostgresql "postgresql.service" ++ optional useMysql "mysql.service";

i hope someone who was never using `createDatabase` could chime in here: if you're using a remote postgresql instance, this change might be unwanted? i'm not totally sure how systemd `requires` interacts with services that aren't enabled.
