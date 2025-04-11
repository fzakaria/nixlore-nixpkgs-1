From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.*: use the same apple-sdk_13 for all subpackages
Date: Fri, 11 Apr 2025 21:07:26 +0000
Message-ID: <398010.rc2040297161@nixpkgs.nixlore.dev>
In-Reply-To: <398010.patch.e8a40a55b0e3@nixpkgs.nixlore.dev>
References: <398010@nixpkgs.nixlore.dev> <398010.patch.e8a40a55b0e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398010#discussion_r2040297161
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -35,10 +35,7 @@
>    wayland-protocols,
>    enableAlsa ? stdenv.hostPlatform.isLinux,
>    alsa-lib,
> -  # TODO: fix once x86_64-darwin sdk updated
> -  enableCocoa ? (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64),
> -  Cocoa,
> -  OpenGL,
> +  enableCocoa ? stdenv.hostPlatform.isDarwin,

this should be tested; not an equivalent change
