From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb-connector-c: switch links over to github
Date: Sun, 03 Dec 2023 02:23:14 +0000
Message-ID: <270569.rc1412911127@nixpkgs.nixlore.dev>
In-Reply-To: <270569.patch.5de4edd389e6@nixpkgs.nixlore.dev>
References: <270569@nixpkgs.nixlore.dev> <270569.patch.5de4edd389e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270569#discussion_r1412911127
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/connector-c/default.nix b/pkgs/servers/sql/mariadb/connector-c/default.nix
> @@ -14,7 +14,7 @@ in stdenv.mkDerivation {
>    inherit version;
>  
>    src = fetchurl {
> -    url = "https://downloads.mariadb.com/Connectors/c/connector-c-${version}/mariadb-connector-c-${version}-src.tar.gz";
> +    url = "https://github.com/mariadb-corporation/mariadb-connector-c/archive/refs/tags/v${version}.tar.gz";

Can we use `fetchFromGitHub`? because I think it is preferable on dynamically generated archives.
