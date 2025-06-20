From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: add php-systemd extension if log_type is "systemd"
Date: Fri, 20 Jun 2025 16:07:04 +0000
Message-ID: <416735.rc2159313100@nixpkgs.nixlore.dev>
In-Reply-To: <416735.patch.589374dd71f7@nixpkgs.nixlore.dev>
References: <416735@nixpkgs.nixlore.dev> <416735.patch.589374dd71f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416735#discussion_r2159313100
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -95,6 +95,7 @@ let
>          ++ optional cfg.caching.apcu apcu
>          ++ optional cfg.caching.redis redis
>          ++ optional cfg.caching.memcached memcached
> +        ++ optional (cfg.settings.log_type == "systemd") cfg.phpPackage.extensions.systemd

Doesn't evaluate for me:

```
       error: attribute 'systemd' missing
       at /home/ma27/Projects/nixpkgs-hack/nixos/modules/services/web-apps/nextcloud.nix:98:84:
           97|         ++ optional cfg.caching.memcached memcached
           98|         ++ optional (cfg.settings.log_type == "systemd") cfg.phpPackage.extensions.systemd
             |                                                                                    ^
           99|       )
```
