From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nextcloud28: init at 28.0.0, nextcloud27: 27.1.4 -> 27.1.5, nextcloud26: 26.0.9 -> 26.0.10
Date: Thu, 14 Dec 2023 00:07:40 +0000
Message-ID: <273858.rc1426009456@nixpkgs.nixlore.dev>
In-Reply-To: <273858.patch.f718012d9226@nixpkgs.nixlore.dev>
References: <273858@nixpkgs.nixlore.dev> <273858.patch.f718012d9226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273858#discussion_r1426009456
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -28,6 +28,7 @@ let
>    phpPackage = cfg.phpPackage.buildEnv {
>      extensions = { enabled, all }:
>        (with all; enabled
> +        ++ [ bz2 intl sodium ] # recommended

Small note: I've checked the php-with-extensions derivation used by nextcloud and intl and sodium where already in there but I don't think it hurts listing them twice.
