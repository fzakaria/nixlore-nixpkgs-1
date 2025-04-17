From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pygame: mark as broken on darwin
Date: Thu, 17 Apr 2025 14:39:18 +0000
Message-ID: <399467.rc2049106174@nixpkgs.nixlore.dev>
In-Reply-To: <399467.patch.b5ad0ced93ad@nixpkgs.nixlore.dev>
References: <399467@nixpkgs.nixlore.dev> <399467.patch.b5ad0ced93ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399467#discussion_r2049106174
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygame/default.nix b/pkgs/development/python-modules/pygame/default.nix
> @@ -122,5 +122,9 @@ buildPythonPackage rec {
>      license = lib.licenses.lgpl21Plus;
>      maintainers = with lib.maintainers; [ emilytrau ];
>      platforms = lib.platforms.unix;
> +    badPlatforms = [
> +      # Several tests segfault
> +      lib.systems.inspect.patterns.isDarwin
> +    ];

What happened to the good ol' `broken = stdenv.hostPlatform.isDarwin` :smile: ?
