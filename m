From: "lukasMeKo" <lukasMeKo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add php-systemd extension if log_type is "systemd"
Date: Sat, 21 Jun 2025 06:49:56 +0000
Message-ID: <416735.rc2159891153@nixpkgs.nixlore.dev>
In-Reply-To: <416735.rc2159313100@nixpkgs.nixlore.dev>
References: <416735@nixpkgs.nixlore.dev> <416735.rc2159313100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416735#discussion_r2159891153
X-GitHub-Login: lukasMeKo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -95,6 +95,7 @@ let
>          ++ optional cfg.caching.apcu apcu
>          ++ optional cfg.caching.redis redis
>          ++ optional cfg.caching.memcached memcached
> +        ++ optional (cfg.settings.log_type == "systemd") cfg.phpPackage.extensions.systemd

Hi, forgot to rebase after #416733 got merged. I have just rebased and also dropped the `cfg.phpPackage.extensions`.
