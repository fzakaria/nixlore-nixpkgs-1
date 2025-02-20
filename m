From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android-tools: 35.0.1 -> 35.0.2
Date: Thu, 20 Feb 2025 01:02:08 +0000
Message-ID: <382382.rc1962600380@nixpkgs.nixlore.dev>
In-Reply-To: <382382.patch.55f1687f4730@nixpkgs.nixlore.dev>
References: <382382@nixpkgs.nixlore.dev> <382382.patch.55f1687f4730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382382#discussion_r1962600380
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -38,23 +39,33 @@ stdenv.mkDerivation rec {
> [...]
>  
>    preConfigure = ''
>      export GOCACHE=$TMPDIR/go-cache
>    '';
>  
> -  meta = with lib; {
> +  # android-tools uses libusb API that has not been released yet
> +  # use newer bundled libusb until the new libusb release arrive

Can we include a link to relevant upstream (whether android-tools or libusb) discussions here? And if it's known yet what version of libusb will ship the relevant API, calling out that specific version here might be useful.
