From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix pg_config / postgresql headers moved to dev output
Date: Sat, 24 Aug 2024 13:30:02 +0000
Message-ID: <336994.rc1729985305@nixpkgs.nixlore.dev>
In-Reply-To: <336994.patch.050689db307b@nixpkgs.nixlore.dev>
References: <336994@nixpkgs.nixlore.dev> <336994.patch.050689db307b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336994#discussion_r1729985305
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -74,11 +74,17 @@ let
>  
>      nativeBuildInputs = [
>        cython
> +      # needed to find pg_config with strictDeps
> +      # TODO: switch to pkg-config upstream

For whom is that TODO? I'm not going to do it, and I don't know whether upstream intends to.
