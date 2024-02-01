From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 01 Feb 2024 21:08:09 +0000
Message-ID: <278454.rc1475151380@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1475132579@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1475132579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1475151380
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mealie/mealie-frontend.nix b/pkgs/by-name/me/mealie/mealie-frontend.nix
> @@ -0,0 +1,46 @@
> +src: version:
> +{ lib, fetchYarnDeps, nodejs_18, prefetch-yarn-deps, stdenv, ... }: stdenv.mkDerivation {
> +  name = "mealie-frontend";
> +  inherit version;
> +  src = "${src}/frontend";
> +
> +  yarnOfflineCache = fetchYarnDeps {
> +    yarnLock = "${src}/frontend/yarn.lock";

No this is fine, as long as your specify the hash.
