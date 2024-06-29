From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: add OpenCL support
Date: Sat, 29 Jun 2024 13:13:53 +0000
Message-ID: <280482.rc1659819833@nixpkgs.nixlore.dev>
In-Reply-To: <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
References: <280482@nixpkgs.nixlore.dev> <280482.patch.eac595161a60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280482#discussion_r1659819833
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/john/default.nix b/pkgs/tools/security/john/default.nix
> @@ -1,5 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, openssl, nss, nspr, libkrb5, gmp, zlib, libpcap, re2
> -, gcc, python3Packages, perl, perlPackages, makeWrapper, }:
> +, gcc, python3Packages, perl, perlPackages, opencl-headers, ocl-icd, substituteAll, makeWrapper

Make this optional, [like this](https://github.com/NixOS/nixpkgs/blob/690518e96630dc350aef116f89c1b9f29c3bb9bc/pkgs/by-name/wa/waybar/package.nix#L49)

Can default to true, if this does not modify default behaviour. Non-opencl usage should work fine. 

Please also confirm if it works normally as it is, (ie, without the OpenCL drivers exposed in `run/opengl-drivers` by using `hardware.graphics` option or some sort)
