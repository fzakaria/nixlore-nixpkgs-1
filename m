From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pympress: fix gstreamer support
Date: Thu, 13 Jun 2024 17:41:15 +0000
Message-ID: <319525.rc1638653646@nixpkgs.nixlore.dev>
In-Reply-To: <319525.patch.5a16017bcd2e@nixpkgs.nixlore.dev>
References: <319525@nixpkgs.nixlore.dev> <319525.patch.5a16017bcd2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319525#discussion_r1638653646
X-GitHub-Login: SuperSandro2000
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

```suggestion
    gst_all_1.gstreamer
    gst_all_1.gst-plugins-base
    gst_all_1.gst-plugins-bad
    (gst_all_1.gst-plugins-good.override {gtkSupport = true;})
```
That's what I take from the upstream docs https://github.com/Cimbali/pympress/blob/fc5ebfc79b5255ea801e4935aaa33f7bcadc595d/README.md#media-and-autoplay

I am not sure if the others are even used or loaded on demand.
