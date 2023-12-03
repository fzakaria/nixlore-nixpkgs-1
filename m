From: "puetzk" <puetzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qt6.qtmultimedia: Enable ffmpeg/VAAPI backend
Date: Sun, 03 Dec 2023 20:23:51 +0000
Message-ID: <271922.rc1413200318@nixpkgs.nixlore.dev>
In-Reply-To: <271922.patch.7e886531a2b9@nixpkgs.nixlore.dev>
References: <271922@nixpkgs.nixlore.dev> <271922.patch.7e886531a2b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271922#discussion_r1413200318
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

Another possible approach here would presumably be to somehow set an rpath, but `runtimeDependencies = [ libva.out ]` didn't work. I am not very familiar with this stuff, but found that pattern in e.g. 
https://github.com/NixOS/nixpkgs/blob/c2273e116f7651f0deda59f9ebd83063a66a62c0/pkgs/applications/networking/browsers/firefox-bin/default.nix#L90-L92

I presume it worked there but not here because firefox's derivation owns the top-level executable, but qtmultimedia only has libraries/plugins and `DT_RUNPATH` isn't transitive. 

Either solution would cause qtmultimedia-6.6.1/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so to menton libva's store path, and thus make it part of the closure. And in fact we had it in the closure already anyway (via part of ffmpeg-6.0-lib). And squashing this kind of "use if it it happens to be found" variability is a big part of nix's purpose.

So it seems simplest to just to tell Qt we would prefer that it simply [link QFFmpegMediaPlugin to LIBRARIES VAAPI::VAAPI
](https://github.com/qt/qtmultimedia/blob/5f78c51aea34666b0440533eddc7f2b5f0a350dc/src/plugins/multimedia/ffmpeg/CMakeLists.txt#L120) resulting in an ordinary `DT_NEEDED`.

But I'm still relatively new to nix, and even more to nixpkgs, so I'd welcome any reviewer feedback on what's preferred in cases where upstream uses `dlopen` as a way to have optional features...
