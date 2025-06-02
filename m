From: "youyoumu" <youyoumu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell: Screencasts are recorded in VP8, not in H.264 because of missing GStreamer plugins
Date: Mon, 02 Jun 2025 15:13:13 +0000
Message-ID: <409755.c2931205330@nixpkgs.nixlore.dev>
In-Reply-To: <409755@nixpkgs.nixlore.dev>
References: <409755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409755#issuecomment-2931205330
X-GitHub-Login: youyoumu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got Kooha and Gnome Shell's screencast working with .mp4 after i added this

```nix
  environment.sessionVariables.GST_PLUGIN_SYSTEM_PATH_1_0 = pkgs.lib.mkForce (
    pkgs.lib.concatStringsSep ":" [
      "${pkgs.gst_all_1.gstreamer}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-base}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-good}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-bad}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-plugins-ugly}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-libav}/lib/gstreamer-1.0"
      "${pkgs.gst_all_1.gst-vaapi}/lib/gstreamer-1.0"
    ]
  );
```
