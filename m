From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: increase file descriptors for installCheck
Date: Thu, 11 Apr 2024 03:38:30 +0000
Message-ID: <303245.rc1560396544@nixpkgs.nixlore.dev>
In-Reply-To: <303245.patch.1a55c25e86ca@nixpkgs.nixlore.dev>
References: <303245@nixpkgs.nixlore.dev> <303245.patch.1a55c25e86ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303245#discussion_r1560396544
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/duckdb/default.nix b/pkgs/development/libraries/duckdb/default.nix
> @@ -108,6 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
>      in
>      ''
>        runHook preInstallCheck
> +      (($(ulimit -n) < 1024)) && ulimit -n 1024

If `$(ulimit -n) < 1024` doesn't return 0, won't the build fail directly here?
