From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nextcloud: Cleanup old deprecation warnings
Date: Wed, 05 Jun 2024 10:04:22 +0000
Message-ID: <317397.rc1627418800@nixpkgs.nixlore.dev>
In-Reply-To: <317397.patch.9e03c08fc7ff@nixpkgs.nixlore.dev>
References: <317397@nixpkgs.nixlore.dev> <317397.patch.9e03c08fc7ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317397#discussion_r1627418800
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -811,31 +777,9 @@ in {
> [...]
> -              nextcloud defined in an overlay, please set `services.nextcloud.package` to
> -              `pkgs.nextcloud`.
> -            ''
> -          else if versionOlder stateVersion "23.05" then nextcloud25
> -          else if versionOlder stateVersion "23.11" then nextcloud26
> -          else if versionOlder stateVersion "24.05" then nextcloud27
> -          else nextcloud29
> -        );

Shouldn't we keep a default for package based on stateVersion?
