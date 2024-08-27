From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] musly: add patches for FFmpeg 7, C++17, and external deps; kissfft: build with CMake; libresample: 0.1.3 -> 0.1.4-unstable-2024-08-23
Date: Tue, 27 Aug 2024 12:12:09 +0000
Message-ID: <332035.rc1732729155@nixpkgs.nixlore.dev>
In-Reply-To: <332035.rc1726493769@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev> <332035.rc1726493769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035#discussion_r1732729155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libresample/package.nix b/pkgs/by-name/li/libresample/package.nix
> @@ -26,12 +29,13 @@ stdenv.mkDerivation rec {
>  
>    meta = {
>      description = "Real-time library for sampling rate conversion library";
> -    license = lib.licenses.lgpl2Plus;
> -    homepage = "https://ccrma.stanford.edu/~jos/resample/Free_Resampling_Software.html";
> +    homepage = "https://github.com/minorninth/libresample";
> +    license = lib.licenses.bsd3; # OR LGPL-2.1-or-later

Right now meta.licenses is always the collection of all licenses the project uses and we don't reflect the details. Anything else is done wrong.
