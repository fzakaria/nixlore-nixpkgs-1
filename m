From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] orca-slicer: Don't show update dialog by default
Date: Thu, 06 Mar 2025 00:15:05 +0000
Message-ID: <378396.rc1982366135@nixpkgs.nixlore.dev>
In-Reply-To: <378396.rc1982311662@nixpkgs.nixlore.dev>
References: <378396@nixpkgs.nixlore.dev> <378396.rc1982311662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378396#discussion_r1982366135
X-GitHub-Login: SuperSandro2000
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

also see below comment. If you would push any commit to that branch or rebase, the hash would be different. If the PR would be merged this couldn't happen anymore, but since it is not, we need to fetch the specific commit.
