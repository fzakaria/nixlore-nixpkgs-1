From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencv4: 4.7.0 -> 4.9.0
Date: Sun, 25 Feb 2024 19:28:03 +0000
Message-ID: <289994.rc1501881919@nixpkgs.nixlore.dev>
In-Reply-To: <289994.patch.b79beadd1e07@nixpkgs.nixlore.dev>
References: <289994@nixpkgs.nixlore.dev> <289994.patch.b79beadd1e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289994#discussion_r1501881919
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencv/4.x.nix b/pkgs/development/libraries/opencv/4.x.nix
> @@ -315,11 +307,12 @@ effectiveStdenv.mkDerivation {
> [...]
>        [ VideoDecodeAcceleration bzip2 ]
> -    ++ lib.optionals enableGStreamer (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good ])
> +    ++ lib.optionals (enableGStreamer && effectiveStdenv.isLinux) (with gst_all_1; [ gstreamer gst-plugins-base gst-plugins-good elfutils orc libunwind zstd ])
>      ++ lib.optional enableOvis ogre
>      ++ lib.optional enableGPhoto2 libgphoto2
>      ++ lib.optional enableDC1394 libdc1394
>      ++ lib.optional enableEigen eigen
> +    ++ lib.optional enableVA libva

Nit: I feel like changing from `optional` to `optionals` whenever a line is to be touched anyway
