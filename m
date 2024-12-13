From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Fri, 13 Dec 2024 16:26:41 +0000
Message-ID: <359659.rc1884182357@nixpkgs.nixlore.dev>
In-Reply-To: <359659.rc1884168366@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev> <359659.rc1884168366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#discussion_r1884182357
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
> @@ -7,27 +7,35 @@ assert lib.xor withLibiodbc withUnixODBC;
>  
>  stdenv.mkDerivation rec {
>    pname = "psqlodbc";
> -  version = "16.00.0000";
> +  version = "${builtins.replaceStrings ["_"] ["."] (lib.strings.removePrefix "REL-" src.rev)}";

Yeah, I do agree in principal. Couldn't make it work easily with nix-update-script, though. I used this pattern in some PG extensions before. Random example:

https://github.com/NixOS/nixpkgs/blob/2aa4a2817803497c91d0d96401594e2bf5d9ec1a/pkgs/servers/sql/postgresql/ext/pg_squeeze.nix#L13-L20

Maybe I'm just missing something, though.
