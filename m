From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] musly: add patches for FFmpeg 7, C++17, and external deps; kissfft: build with CMake; libresample: 0.1.3 -> 0.1.4-unstable-2024-08-23
Date: Thu, 22 Aug 2024 14:18:13 +0000
Message-ID: <332035.rc1727151809@nixpkgs.nixlore.dev>
In-Reply-To: <332035.rc1726493769@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev> <332035.rc1726493769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035#discussion_r1727151809
X-GitHub-Login: emilazy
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

As far as I can tell, this would make any software bill of materials for a Nix project using `libresample` strictly less useful, given that LGPL 2.1+’s requirements are a superset of BSD3’s, and there are examples of doing it the other way in‐tree (I suspect many dual licenses just aren’t represented at all, actually). However if you want me to make it less useful I can.
