From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Sat, 14 Dec 2024 18:25:36 +0000
Message-ID: <359659.rc1885315851@nixpkgs.nixlore.dev>
In-Reply-To: <359659.patch.546ece569b66@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev> <359659.patch.546ece569b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#discussion_r1885315851
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ps/psqlodbc/package.nix b/pkgs/by-name/ps/psqlodbc/package.nix
> @@ -14,35 +16,45 @@ assert lib.xor withLibiodbc withUnixODBC;
> [...]
>  
> -  src = fetchurl {
> -    url = "mirror://postgresql/odbc/versions.old/src/${pname}-${version}.tar.gz";
> -    hash = "sha256-r9iS+J0uzujT87IxTxvVvy0CIBhyxuNDHlwxCW7KTIs=";
> +  src = fetchFromGitHub {
> +    owner = "postgresql-interfaces";
> +    repo = "psqlodbc";
> +    rev = "REL-17_00_0002";

I think this is actually a `tag`
