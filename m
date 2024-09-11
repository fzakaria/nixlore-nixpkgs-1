From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wakapi: add database options; gate db creation behind database.createLocally
Date: Wed, 11 Sep 2024 11:23:33 +0000
Message-ID: <341176.rc1754135425@nixpkgs.nixlore.dev>
In-Reply-To: <341176.rc1754121246@nixpkgs.nixlore.dev>
References: <341176@nixpkgs.nixlore.dev> <341176.rc1754121246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341176#discussion_r1754135425
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wakapi.nix b/nixos/modules/services/web-apps/wakapi.nix
> @@ -134,6 +188,10 @@ in
>          assertion = cfg.smtpPassword != null -> cfg.smtpPasswordFile != null;
>          message = "Both `services.wakapi.smtpPassword` `services.wakapi.smtpPasswordFile` should not be set at the same time.";
>        }
> +      {
> +        assertion = cfg.db.createLocally -> cfg.db.dialect != null;
> +        message = "`services.wakapi.database.createLocally` is true, but a database dialect is not set!";

Though null already covers "not postgres". I'm not sure, maybe it's safer to just mention we only support postgresql.
