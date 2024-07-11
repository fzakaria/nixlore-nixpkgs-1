From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-web: init at 0.9.5
Date: Thu, 11 Jul 2024 11:02:32 +0000
Message-ID: <325824.rc1673826438@nixpkgs.nixlore.dev>
In-Reply-To: <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
References: <325824@nixpkgs.nixlore.dev> <325824.patch.c0d4dcc6fdb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325824#discussion_r1673826438
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
> @@ -35,18 +35,36 @@ stdenv.mkDerivation (finalAttrs: rec {
> [...]
> -    license = lib.licenses.agpl3Only;
> -    maintainers = with lib.maintainers; [
> -      surfaceflinger
> -      pinpox
> -    ];
> -    platforms = lib.platforms.all;
> -  };
> +  passthru.withEndpoint = { publicEndpoint }:

I don't think this is a good interface to configure this. I think a dedicated NixOS module would be better.
