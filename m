From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: Don't show update dialog by default
Date: Wed, 05 Mar 2025 23:16:00 +0000
Message-ID: <378396.rc1982319798@nixpkgs.nixlore.dev>
In-Reply-To: <378396.rc1982311662@nixpkgs.nixlore.dev>
References: <378396@nixpkgs.nixlore.dev> <378396.rc1982311662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378396#discussion_r1982319798
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/or/orca-slicer/package.nix b/pkgs/by-name/or/orca-slicer/package.nix
> @@ -126,7 +127,15 @@ stdenv.mkDerivation rec {
> [...]
>      ./patches/0001-not-for-upstream-CMakeLists-Link-against-webkit2gtk-.patch
> +    # Link opencv_core and opencv_imgproc instead of opencv_world
>      ./patches/dont-link-opencv-world-orca.patch
> +    # The changeset from https://github.com/SoftFever/OrcaSlicer/pull/7650, can be removed when that PR gets merged
> +    # Allows disabling the update nag screen
> +    (fetchpatch {
> +      name = "pr-7650-configurable-update-check.patch";
> +      url = "https://github.com/SoftFever/OrcaSlicer/pull/7650.patch";

the /pull/ url is more clear whats going on
