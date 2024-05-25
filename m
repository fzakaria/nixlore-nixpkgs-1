From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Sat, 25 May 2024 18:55:00 +0000
Message-ID: <311198.rc1614810650@nixpkgs.nixlore.dev>
In-Reply-To: <311198.rc1614790510@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.rc1614790510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1614810650
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bsddb3/default.nix b/pkgs/development/python-modules/bsddb3/default.nix
> @@ -31,7 +39,13 @@ buildPythonPackage rec {
> [...]
>    #setupPyBuildFlags = [ "--berkeley-db=${pkgs.db}" ];
> +
>    # We can also use a variable
> +  # See : https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1597746759
> +  env = {
> +    BERKELEYDB_INCDIR = "${lib.getDev pkgs.db}/include";
> +    BERKELEYDB_LIBDIR = "${lib.getLib pkgs.db}/lib";
> +  };

Seems I did something wrong, thanks for the review, I'll fix this. The change was meant for `berkeleydb` not for `bsddb3`, yes, I probably something once I had to resolve conflicts.
