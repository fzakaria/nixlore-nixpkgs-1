From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: Enable ffmpeg/VAAPI backend
Date: Sun, 03 Dec 2023 22:51:56 +0000
Message-ID: <271922.rc1413227636@nixpkgs.nixlore.dev>
In-Reply-To: <271922.rc1413200318@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev> <271922.rc1413200318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922#discussion_r1413227636
X-GitHub-Login: puetzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia.nix
> @@ -33,6 +33,8 @@ qtModule {
>      ++ lib.optionals stdenv.isLinux [ gstreamer gst-plugins-base gst-plugins-good gst-libav gst-vaapi ]
>      ++ lib.optionals stdenv.isDarwin [ VideoToolbox ];
>  
> +  cmakeFlags = [ "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0" ];

rebased to fix the merge conflict vs #269475 (in release notes) - which, coincidentally, may be somewhat related to the question of how we would like QtMultimedia (and ffmpeg itself) to find hardware-acceleration dependencies like CUDA/VAAPI (and possibly libvdpau in the future, though QtMultimedia [currently has AV_HWDEVICE_TYPE_VDPAU disabled](https://github.com/qt/qtmultimedia/blob/99e8b04d31ca21a6bf19ffa520085e02d6691c62/src/plugins/multimedia/ffmpeg/qffmpeghwaccel.cpp#L46-L49).
