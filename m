From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gmt: fix build
Date: Mon, 23 Sep 2024 17:11:23 +0000
Message-ID: <343919.rc1771812352@nixpkgs.nixlore.dev>
In-Reply-To: <343919.rc1771653946@nixpkgs.nixlore.dev>
References: <343919@nixpkgs.nixlore.dev> <343919.rc1771653946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343919#discussion_r1771812352
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmt/package.nix b/pkgs/by-name/gm/gmt/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +      surfaces and 3D perspective views. It supports many map projections and
> +      transformations and includes supporting data such as coastlines, rivers,
> +      and political boundaries and optionally country polygons.
> +    '';
> +    platforms = lib.platforms.unix;
> +    license = licenses.lgpl3Plus;
> +    maintainers = with maintainers; [ tviti ];
> +    broken = stdenv.isDarwin && stdenv.isAarch64;

That resolved one of the compile issues👍 yet the following still remains:

```
  /tmp/nix-build-gmt-6.5.0.drv-1/source/src/gmt_vector.c:1374:20: error: unknown type name '__LAPACK_int'
              (const __LAPACK_int * _Nonnull)&na, (const __LAPACK_int * _Nonnull)&nb, (const __LAPACK_int * _Nonnull)&nc,
```
