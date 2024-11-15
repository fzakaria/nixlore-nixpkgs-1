From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: 7.7.5 -> 7.9.2
Date: Fri, 15 Nov 2024 22:32:47 +0000
Message-ID: <345941.rc1844609090@nixpkgs.nixlore.dev>
In-Reply-To: <345941.rc1844601233@nixpkgs.nixlore.dev>
References: <345941@nixpkgs.nixlore.dev> <345941.rc1844601233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345941#discussion_r1844609090
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -1,28 +1,51 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  postgresql,
> +  python3,
> +  stdenv,
> +}:
>  
>  stdenv.mkDerivation rec {

This is using a fixed point for no good reason. `rec` has better performance eval wise.
