From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: Don't show update dialog by default
Date: Mon, 03 Feb 2025 14:37:17 +0000
Message-ID: <378396.rc1939488631@nixpkgs.nixlore.dev>
In-Reply-To: <378396.rc1938342632@nixpkgs.nixlore.dev>
References: <378396@nixpkgs.nixlore.dev> <378396.rc1938342632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378396#discussion_r1939488631
X-GitHub-Login: SuperSandro2000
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

> Mostly thought it was too small to bother fetching it with a web request

we almost always fetch patches unless they don't cleanly apply or are not applicable to upstream.

Also a 120 lines is not to small, I would say a small patch is at most 20 lines.

> there are no licensing issues

There cannot be any licensing issues here. The is submitted upstream and is under the same license as the software and we properly attribute its source.

---

patches are always fetched using fetchpatch to make sure they do not contain any data that might invalidate the hash later on.
