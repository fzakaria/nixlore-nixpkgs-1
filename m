From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.7.2 -> 0.8.1
Date: Sat, 22 Jun 2024 13:21:01 +0000
Message-ID: <321736.rc1649698004@nixpkgs.nixlore.dev>
In-Reply-To: <321736.patch.0506fb140b8b@nixpkgs.nixlore.dev>
References: <321736@nixpkgs.nixlore.dev> <321736.patch.0506fb140b8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321736#discussion_r1649698004
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tuba/default.nix b/pkgs/applications/misc/tuba/default.nix
> @@ -67,20 +70,26 @@ stdenv.mkDerivation rec {
>      gst-plugins-base
>      (gst-plugins-good.override { gtkSupport = true; })
>      gst-plugins-bad
> -  ]);
> +  ]) ++ lib.optionals clapperSupport [

LGTM. At first I thought we may not need Gstreamer packages in `buildInputs` if we have `clapper`, then I realized that the clapper library loads Gstreamer from `GST_PLUGIN_SYSTEM_PATH_1_0` so yeah, they are still needed
