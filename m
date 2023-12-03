From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: Enable ffmpeg/VAAPI backend
Date: Sun, 03 Dec 2023 22:55:34 +0000
Message-ID: <271922.rc1413228332@nixpkgs.nixlore.dev>
In-Reply-To: <271922.patch.7e886531a2b9@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev> <271922.patch.7e886531a2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922#discussion_r1413228332
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -23,12 +27,14 @@
> [...]
>    pname = "qtmultimedia";
>    nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ libunwind orc ]
> -    ++ lib.optionals stdenv.isLinux [ libpulseaudio elfutils alsa-lib wayland ];
> -  propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools ]
> +  buildInputs = [ libunwind orc ffmpeg_6 ]
> +    ++ lib.optionals stdenv.isLinux [ libpulseaudio elfutils alsa-lib wayland libXrandr libva ];
> +  propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools qtquick3d  ]

```suggestion
  propagatedBuildInputs = [ qtbase qtdeclarative qtsvg qtshadertools qtquick3d ]
```
