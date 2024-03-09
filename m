From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: split -lib and -dev outputs cleanly
Date: Sat, 09 Mar 2024 14:22:04 +0000
Message-ID: <294504.rc1518580484@nixpkgs.nixlore.dev>
In-Reply-To: <294504@nixpkgs.nixlore.dev>
References: <294504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294504#discussion_r1518580484
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -73,11 +73,18 @@ let
>  
>      nativeBuildInputs = [
>        cython_3
> +      # needed to find pg_config with strictDeps
> +      # TODO: switch to pkg-config upstream
> +      # https://github.com/psycopg/psycopg2/issues/1001

wrong psycopg, this is psycopg(3).
