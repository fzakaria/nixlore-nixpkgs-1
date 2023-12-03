From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: Enable ffmpeg/VAAPI backend
Date: Sun, 03 Dec 2023 22:57:03 +0000
Message-ID: <271922.rc1413228533@nixpkgs.nixlore.dev>
In-Reply-To: <271922.rc1413200318@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev> <271922.rc1413200318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922#discussion_r1413228533
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -33,6 +33,8 @@ qtModule {
>      ++ lib.optionals stdenv.isLinux [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ]
>      ++ lib.optionals stdenv.isDarwin [ VideoToolbox ];
>  
> +  cmakeFlags = [ "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0" ];

> but `runtimeDependencies = [ libva.out ]` didn't work.

By default this is not used in stdenv.

Is this just about which libva is being used or the graphics driver? If it is just the former I don't know why we shouldn't hardcode it.
