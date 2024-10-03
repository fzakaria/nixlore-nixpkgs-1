From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgis: 3.4.3 -> 3.5.0
Date: Thu, 03 Oct 2024 17:31:42 +0000
Message-ID: <346151.rc1786612133@nixpkgs.nixlore.dev>
In-Reply-To: <346151.rc1786562092@nixpkgs.nixlore.dev>
References: <346151@nixpkgs.nixlore.dev> <346151.rc1786562092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346151#discussion_r1786612133
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgis.nix b/nixos/tests/postgis.nix
> @@ -26,5 +26,9 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>      master.succeed("sudo -u postgres psql -c 'CREATE EXTENSION postgis;'")
>      master.succeed("sudo -u postgres psql -c 'CREATE EXTENSION postgis_raster;'")
>      master.succeed("sudo -u postgres psql -c 'CREATE EXTENSION postgis_topology;'")
> +    master.succeed("sudo -u postgres psql -c 'select postgis_version();'")
> +    master.succeed("[ \"$(sudo -u postgres psql --no-psqlrc --tuples-only -c 'select postgis_version();')\" = \" 3.5 USE_GEOS=1 USE_PROJ=1 USE_STATS=1\" ]")

Changed by using the package version directly.
