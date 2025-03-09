From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] {movim,nixos/movim}: fix database options
Date: Sun, 09 Mar 2025 13:00:45 +0000
Message-ID: <388428.rc1986317659@nixpkgs.nixlore.dev>
In-Reply-To: <388428.patch.076fdda0133c@nixpkgs.nixlore.dev>
References: <388428@nixpkgs.nixlore.dev> <388428.patch.076fdda0133c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388428#discussion_r1986317659
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
> @@ -53,10 +53,14 @@ let
>        p = cfg.package.override (
>          {
>            inherit phpCfg;
> -          withPgsql = cfg.database.type == "pgsql";
> -          withMysql = cfg.database.type == "mysql";
>            inherit (cfg) minifyStaticFiles;
>          }
> +        // lib.optionalAttrs (cfg.database.type == "postgresql") {

`cfg.database.type` is a current bug… should be `"postgresql"`
