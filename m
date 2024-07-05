From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pyside2: mark as broken on darwin
Date: Fri, 05 Jul 2024 22:27:20 +0000
Message-ID: <324758.rc1667190225@nixpkgs.nixlore.dev>
In-Reply-To: <324758.patch.d7b200a19781@nixpkgs.nixlore.dev>
References: <324758@nixpkgs.nixlore.dev> <324758.patch.d7b200a19781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324758#discussion_r1667190225
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
> @@ -79,5 +79,6 @@ stdenv.mkDerivation rec {
>      license = licenses.lgpl21;
>      homepage = "https://wiki.qt.io/Qt_for_Python";
>      maintainers = with maintainers; [ gebner ];
> +    broken = stdenv.isDarwin;

```suggestion
    platforms = platforms.all;
    broken = stdenv.isDarwin;
```

It surprises me that the failure was not tracked by Hydra due to missing platforms: https://hydra.nixos.org/eval/1807459?filter=pyside2&compare=1807454&full=
