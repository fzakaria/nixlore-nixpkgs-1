From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: Don't show update dialog by default
Date: Sat, 01 Feb 2025 21:06:16 +0000
Message-ID: <378396.rc1938345830@nixpkgs.nixlore.dev>
In-Reply-To: <378396.rc1938342632@nixpkgs.nixlore.dev>
References: <378396@nixpkgs.nixlore.dev> <378396.rc1938342632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378396#discussion_r1938345830
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -126,7 +128,11 @@ stdenv.mkDerivation rec {
>    patches = [
>      # Fix for webkitgtk linking
>      ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
> +    # Link opencv_core and opencv_imgproc instead of opencv_world
>      ./patches/dont-link-opencv-world-orca.patch
> +    # The changeset from https://github.com/SoftFever/OrcaSlicer/pull/7650, can be removed when that PR gets merged
> +    # Allows disabling the update nag screen
> +    ./patches/pr-7650-configurable-update-check.patch

Mostly thought it was too small to bother fetching it with a web request, and there are no licensing issues or anything like that because I wrote it. Do you think it should be a `fetchurl` or something instead?
