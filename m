From: "leon-erd" <leon-erd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pympress: fix gstreamer support
Date: Thu, 13 Jun 2024 20:46:47 +0000
Message-ID: <319525.rc1638891585@nixpkgs.nixlore.dev>
In-Reply-To: <319525.rc1638653646@nixpkgs.nixlore.dev>
References: <319525@nixpkgs.nixlore.dev> <319525.rc1638653646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319525#discussion_r1638891585
X-GitHub-Login: leon-erd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/pympress/default.nix b/pkgs/applications/office/pympress/default.nix
> @@ -29,7 +30,16 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    libcanberra-gtk3
> +    gst_all_1.gstreamer
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-bad
> +    gst_all_1.gst-plugins-ugly
> +    (gst_all_1.gst-plugins-good.override {gtkSupport = true;})
> +    gst_all_1.gst-libav
> +    gst_all_1.gst-vaapi

I think the video playback is completely handled by gstreamer so I would assume the instance of gstreamer is independent from the rest of the package and can access all available plugins/extensions.
In the upstream docs it says: "and plugins gstreamer-good/-bad/-ugly based on which codecs you need" so why remove `gst_all_1.gst-plugins-ugly`?
I have taken the example from the wiki https://nixos.wiki/wiki/GStreamer for full gstreamer support.
