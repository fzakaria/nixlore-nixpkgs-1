From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] liblxi: fix darwin build, use finalAttrs
Date: Sat, 15 Jun 2024 09:08:55 +0000
Message-ID: <319868.rc1640935126@nixpkgs.nixlore.dev>
In-Reply-To: <319868.patch.83b9550e9187@nixpkgs.nixlore.dev>
References: <319868@nixpkgs.nixlore.dev> <319868.patch.83b9550e9187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319868#discussion_r1640935126
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/liblxi/default.nix b/pkgs/development/libraries/liblxi/default.nix
> @@ -3,17 +3,24 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "liblxi";
>    version = "1.20";
>  
>    src = fetchFromGitHub {
>      owner = "lxi-tools";
>      repo = "liblxi";
> -    rev = "v${version}";

The `finalAttrs` pattern is not really helpful to override `version`, because the hash is not updated at the same time. See #310373 and https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138982188. There is no clear path forward, yet, but migrating to the `finalAttrs` pattern is not an improvement, imho.
