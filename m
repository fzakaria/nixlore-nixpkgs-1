From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wireshark: 4.0.10 -> 4.2.0
Date: Thu, 16 Nov 2023 19:51:23 +0000
Message-ID: <267899.rc1396256450@nixpkgs.nixlore.dev>
In-Reply-To: <267899.patch.9479c06213ab@nixpkgs.nixlore.dev>
References: <267899@nixpkgs.nixlore.dev> <267899.patch.9479c06213ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267899#discussion_r1396256450
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sniffers/wireshark/default.nix b/pkgs/applications/networking/sniffers/wireshark/default.nix
> @@ -133,21 +133,20 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
>      "-DBUILD_wireshark=${if withQt then "ON" else "OFF"}"
> -    "-DENABLE_APPLICATION_BUNDLE=${if withQt && stdenv.isDarwin then "ON" else "OFF"}"
>      # Fix `extcap` and `plugins` paths. See https://bugs.wireshark.org/bugzilla/show_bug.cgi?id=16444
>      "-DCMAKE_INSTALL_LIBDIR=lib"
> +    "-DENABLE_APPLICATION_BUNDLE=${if withQt && stdenv.isDarwin then "ON" else "OFF"}"
>      "-DLEMON_C_COMPILER=cc"
>      "-DUSE_qt6=ON"

```suggestion

```
It think that you can remove this, wireshark now builds using qt6 by default.
