From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] musly: add patches for FFmpeg 7, C++17, and external deps; kissfft: build with CMake; libresample: 0.1.3 -> 0.1.4-unstable-2024-08-23
Date: Tue, 27 Aug 2024 14:28:18 +0000
Message-ID: <332035.rc1732971277@nixpkgs.nixlore.dev>
In-Reply-To: <332035.rc1726493769@nixpkgs.nixlore.dev>
References: <332035@nixpkgs.nixlore.dev> <332035.rc1726493769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332035#discussion_r1732971277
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

I’m not sure you understand how dual licensing works: any downstream can pick any licence, at their option. libresample can be used entirely under the terms of a BSD licence without any consideration of the LGPL terms. Therefore simply declaring BSD is entirely correct: Nixpkgs has the option to choose that licence, is exercising it, and neither Nixpkgs nor any package depending on this library is under any LGPL‐related obligations.

Consider a program that is available under either the GPL or a proprietary, non‐free licence. There are many historical examples of this, for instance Qt. Do you really think that it ought to be declared `licenses = [ lib.licenses.gpl3Only lib.licenses.unfreeRedistributable ]` and flag up unfree warnings, when the whole point is that anyone who receives the software can choose to use it under the terms of the GPL?
