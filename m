From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuba: 0.7.2 -> 0.8.1
Date: Sat, 22 Jun 2024 16:27:38 +0000
Message-ID: <321736.rc1649740308@nixpkgs.nixlore.dev>
In-Reply-To: <321736.rc1649698004@nixpkgs.nixlore.dev>
References: <321736@nixpkgs.nixlore.dev> <321736.rc1649698004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321736#discussion_r1649740308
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

> Maybe moving Gstreamer packages from clapper's buildInputs to its propagatedBuildInputs will work?

I confirmed it works. Just for some reasons I need to change `gst_all_1.gst-plugins-good` to `(gst_all_1.gst-plugins-good.override { gtkSupport = true; })` in `clapper` for it to work.

Here is the diff you can reproduce locally: https://gist.github.com/chuangzhu/eb36c71911d24c3ca90247834836ffb9
