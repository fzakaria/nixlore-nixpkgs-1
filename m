From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Dex support remote postgresql
Date: Sun, 29 Oct 2023 00:52:34 +0000
Message-ID: <263900.rc1375340717@nixpkgs.nixlore.dev>
In-Reply-To: <263900.rc1375322812@nixpkgs.nixlore.dev>
References: <263900@nixpkgs.nixlore.dev> <263900.rc1375322812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263900#discussion_r1375340717
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dex.nix b/nixos/modules/services/web-apps/dex.nix
> @@ -70,7 +87,8 @@ in
>      systemd.services.dex = {
>        description = "dex identity provider";
>        wantedBy = [ "multi-user.target" ];
> -      after = [ "networking.target" ] ++ (optional (cfg.settings.storage.type == "postgres") "postgresql.service");
> +      after = [ "networking.target" ]
> +        ++ (optional (cfg.mount_postgresql) "postgresql.service");

Always a bit nervous with precedence working against me. But this change seems OK...
