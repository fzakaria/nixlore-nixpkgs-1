From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Mon, 07 Jul 2025 20:41:58 +0000
Message-ID: <420393.rc2190977724@nixpkgs.nixlore.dev>
In-Reply-To: <420393.rc2190928323@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev> <420393.rc2190928323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#discussion_r2190977724
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +      url = "https://github.com/asg017/sqlite-vec/commit/608972c9dcbfc7f4583e99fd8de6e5e16da11081.patch";
> +      hash = "sha256-8dfw7zs7z2FYh8DoAxurMYCDMOheg8Zl1XGcPw1A1BM=";
> +      stripLen = 1;
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # This is the actual `sourceRoot` post-`fetchpatch`

The patches apply to `/bindings/python`, but when applied with `sourceRoot = "${src.name}/bindings/python"`, you get `bindings/python/python`:
```sh
  > /private/tmp/nix-build-python3.12-sqlite-vec-0.1.6.drv-0/source/bindings/python
       > total 4.0K
       > drwxr-xr-x 4 _nixbld1 nixbld  128 Jul  7 20:35 .
       > dr-xr-xr-x 5 _nixbld1 nixbld  160 Jan  1  1970 ..
       > -rw-r--r-- 1 _nixbld1 nixbld 1.4K Jan  2  1980 extra_init.py
       > drwxr-xr-x 5 _nixbld1 nixbld  160 Jul  7 20:35 python
```

The only working solution seems to be to set `sourceRoot = "${src.name}/bindings"`, apply the patches with `stripLen=1` (which alter `bindings/python` appropriately), then cd into the now-patched `python` directory for the build.

I've tried `stripLen` values from 1-3 with the full `sourceRoot` and it always fails as shown in `ls` above.

This is a known issue, see https://discourse.nixos.org/t/how-to-apply-patches-with-sourceroot/59727

@samuela did you ever find a satisfactory solution?
