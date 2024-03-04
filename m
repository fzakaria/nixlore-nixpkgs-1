From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zfs: build pyzfs Python module
Date: Mon, 04 Mar 2024 02:30:23 +0000
Message-ID: <293135.rc1510523033@nixpkgs.nixlore.dev>
In-Reply-To: <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
References: <293135@nixpkgs.nixlore.dev> <293135.patch.fe0f5b9b95dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293135#discussion_r1510523033
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/generic.nix b/pkgs/os-specific/linux/zfs/generic.nix
> @@ -111,7 +111,9 @@ let
>      buildInputs = optionals buildUser [ zlib libuuid attr libtirpc pam ]
>        ++ optional buildUser openssl
>        ++ optional buildUser curl
> -      ++ optional (buildUser && enablePython) python3;
> +      ++ optionals (buildUser && enablePython) (with python3Packages; [
> +        python3 packaging setuptools cffi
> +      ]);

```suggestion
      ++ optionals (buildUser && enablePython) (let ps = python3Packages; in [
        python3
        ps.cffi
        ps.packaging
        ps.setuptools
      ]);
```

or something. `with` makes it unclear what is coming from the package set and what is not. I assume none of these Python pkgs are needed at runtime, as then they should go in `propagatedBuildInputs`.

Prefer one-per-line as well (really the whole file should be cleaned-up, but def. no need to do that here).
