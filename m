From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_python39Packages.bsddb3,python312Packages.berke?= =?utf-8?q?leydb,_gramps,_exaile:_mark_broken_from_Pyt=E2=80=A6?=
Date: Mon, 13 May 2024 00:06:56 +0000
Message-ID: <311198.rc1597746759@nixpkgs.nixlore.dev>
In-Reply-To: <311198.patch.c697f2035617@nixpkgs.nixlore.dev>
References: <311198@nixpkgs.nixlore.dev> <311198.patch.c697f2035617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311198#discussion_r1597746759
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/berkeleydb/default.nix b/pkgs/development/python-modules/berkeleydb/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  # Path to database need to be set.
> +  # Somehow the setup.py flag is not propagated.
> +  #setupPyBuildFlags = [ "--berkeley-db=${pkgs.db}" ];
> +  # We can also use a variable
> +  preConfigure = ''
> +    export BERKELEYDB_DIR=${pkgs.db.dev};
> +  '';

Sadly, `setupPyBuildFlags` doesn't work when using `pyproject = true`

Instead of doing `export SOMEVAR=value` inside a phase, you can add `env.SOMEVAR = value;` into the derivation to achieve the same effect.

Also, I think you should set `BERKELEYDB_INCDIR` instead of just `BERKELEY_DIR`, becuase `_DIR` also expects the library files to be in the directory. The only reason it works is becuase `db` is in `buildInputs` too.

---

So, I think you should either keep `buildInputs` and do
```
env.BERKELEYDB_INCDIR = "${lib.getDev pkgs.db}/include";
```
or remove `buildInputs` and do
```
env = {
  BERKELEYDB_INCDIR = "${lib.getDev pkgs.db}/include";
  BERKELEYDB_LIBDIR = "${lib.getLib pkgs.db}/lib";
};
```
