From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: gate `elfutils` on `lib.meta.availableOn stdenv.hostPlatform elfutils`
Date: Wed, 27 Mar 2024 14:46:49 +0000
Message-ID: <299250.rc1541269010@nixpkgs.nixlore.dev>
In-Reply-To: <299250.patch.76d41fbbc37a@nixpkgs.nixlore.dev>
References: <299250@nixpkgs.nixlore.dev> <299250.patch.76d41fbbc37a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299250#discussion_r1541269010
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -28,7 +28,8 @@ qtModule {
>    pname = "qtmultimedia";
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ libunwind orc ffmpeg_6 ]
> -    ++ lib.optionals stdenv.hostPlatform.isLinux [ libpulseaudio elfutils alsa-lib wayland libXrandr libva ];
> +    ++ lib.optionals stdenv.hostPlatform.isLinux [ libpulseaudio alsa-lib wayland libXrandr libva ]

Causes a rebuild.
