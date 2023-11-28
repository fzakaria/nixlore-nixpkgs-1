From: "rhododendrox" <rhododendrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nv-codec-headers-12: 12.0.16.0 -> 12.1.14.0; ffmpeg: 6.0 -> 6.1; jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Tue, 28 Nov 2023 16:17:03 +0000
Message-ID: <270429.rc1408033754@nixpkgs.nixlore.dev>
In-Reply-To: <270429.rc1408000137@nixpkgs.nixlore.dev>
References: <270429@nixpkgs.nixlore.dev> <270429.rc1408000137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270429#discussion_r1408033754
X-GitHub-Login: rhododendrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
> @@ -344,10 +344,6 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace /usr/local/lib/frei0r-1 ${frei0r}/lib/frei0r-1
>      substituteInPlace doc/filters.texi \
>        --replace /usr/local/lib/frei0r-1 ${frei0r}/lib/frei0r-1
> -  '' + lib.optionalString withVulkan ''
> -    # FIXME: horrible hack, remove for next release
> -    substituteInPlace libavutil/hwcontext_vulkan.c \
> -      --replace VK_EXT_VIDEO_DECODE VK_KHR_VIDEO_DECODE

I can confirm they both build. I checked before suggesting the fix.
At least they do on x86_64-linux, although I believe the platform makes no difference in this particular case.
