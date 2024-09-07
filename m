From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.*: build with the macOS 12.3 SDK
Date: Sat, 07 Sep 2024 11:14:42 +0000
Message-ID: <340212.rc1748051723@nixpkgs.nixlore.dev>
In-Reply-To: <340212.rc1747981897@nixpkgs.nixlore.dev>
References: <340212@nixpkgs.nixlore.dev> <340212.rc1747981897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340212#discussion_r1748051723
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/bad/default.nix b/pkgs/development/libraries/gstreamer/bad/default.nix
> @@ -129,11 +129,6 @@ stdenv.mkDerivation rec {
>        src = ./fix-paths.patch;
>        inherit (addDriverRunpath) driverLink;
>      })
> -
> -    # vtdec: Use kVTVideoDecoderReferenceMissingErr only when defined
> -    # <https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/7157>
> -    # TODO: Remove this when the build with the newer SDK works.
> -    ./darwin-old-sdk-fix.patch

Whoops, fixed!

(Thankfully Jujutsu prevents me from forgetting to `git add`, but I messed it up wrangling commits I think.)
