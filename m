From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Tue, 06 Aug 2024 07:39:10 +0000
Message-ID: <332329.rc1705059587@nixpkgs.nixlore.dev>
In-Reply-To: <332329.rc1705046650@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev> <332329.rc1705046650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#discussion_r1705059587
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25993,6 +25993,8 @@ with pkgs;
>  
>    psqlodbc = callPackage ../development/libraries/psqlodbc { };
>  
> +  psqlodbc-unixodbc = callPackage ../development/libraries/psqlodbc { withUnixODBC = true; withLibiodbc = false; };

Yeah, the more I think of it, the less it makes sense to have this + unixODBCDrivers.psql.
