From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgbouncer: systemd support
Date: Thu, 15 Feb 2024 20:44:21 +0000
Message-ID: <285866.rc1491649498@nixpkgs.nixlore.dev>
In-Reply-To: <285866.rc1491464470@nixpkgs.nixlore.dev>
References: <285866@nixpkgs.nixlore.dev> <285866.rc1491464470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285866#discussion_r1491649498
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/pgbouncer.nix b/nixos/modules/services/databases/pgbouncer.nix
> @@ -601,22 +597,21 @@ in {
> [...]
>        wantedBy = [ "multi-user.target" ];
>        serviceConfig = {
> -        Type = "forking";
> +        Type = "notify";
>          User = cfg.user;
>          Group = cfg.group;
> -        ExecStart = "${pkgs.pgbouncer}/bin/pgbouncer -d ${confFile}";
> +        ExecStart = "${pkgs.pgbouncer}/bin/pgbouncer ${confFile}";

I feel like a lot of modules aren't using `lib.getExe` (yet?) but yeah it looks cleaner.
