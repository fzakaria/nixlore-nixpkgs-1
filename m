From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sun, 09 Jun 2024 09:09:15 +0000
Message-ID: <317737.r2106120751@nixpkgs.nixlore.dev>
In-Reply-To: <317737@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#pullrequestreview-2106120751
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

change looks good to me sans merge conflict. tested on master for x64 linux / darwin and seems good. minor nit would be to zero initialize `info = {0};` and `func = NULL;` for paranoia.

tested on x64 linux/darwin (linux output shown below)
```console
$ nix-build -I nixpkgs=. - <<\ENV
let  
  inherit (import <nixpkgs> {})
    buildEnv
    glib-networking
    gst_all_1
    wrapGAppsNoGuiHook
    ;
in
buildEnv rec {
  name = "gstreamer-env";
  paths = with gst_all_1; [
    gstreamer
    gst-plugins-base
    gst-plugins-bad
    gst-plugins-good
  ];
  nativeBuildInputs = [ wrapGAppsNoGuiHook ];
  buildInputs = paths ++ [ glib-networking ];
  pathsToLink = [ "/bin" "/share/man" ];
  postBuild = ''
    rm -- $out/bin/.*
    gappsWrapperArgsHook
    wrapGAppsHook
  '';
}
ENV
$ rm -rf ~/.cache/gstream* ; GST_DEBUG='*soup*:6' result/bin/gst-inspect-1.0 adaptivedemux2
0:00:00.131779254 2205998      0x2629af0 DEBUG    adaptivedemux2-soup gstsouploader.c:216:gst_soup_load_library: LibSoup 2 found
0:00:00.131958380 2205998      0x2629af0 DEBUG    adaptivedemux2-soup gstsouploader.c:238:gst_soup_load_library: Loaded libsoup-2.4.so.1
0:00:00.137940138 2205998      0x2629af0 DEBUG              souputils gstsoupelement.c:37:soup_element_init: binding text domain gst-plugins-good-1.0 to locale dir /nix/store/iwx4012karfxfc18laafdzpym613rky1-gst-plugins-good-1.24.2/share/locale
0:00:00.138040111 2205998      0x2629af0 DEBUG                   soup gstsouploader.c:216:gst_soup_load_library: LibSoup 2 found
0:00:00.138049501 2205998      0x2629af0 DEBUG                   soup gstsouploader.c:238:gst_soup_load_library: Loaded libsoup-2.4.so.1
Plugin Details:
  Name                     adaptivedemux2
  Description              Adaptive Streaming 2 plugin
  Filename                 /nix/store/iwx4012karfxfc18laafdzpym613rky1-gst-plugins-good-1.24.2/lib/gstreamer-1.0/libgstadaptivedemux2.so
  Version                  1.24.2
  License                  LGPL
  Source module            gst-plugins-good
  Documentation            https://gstreamer.freedesktop.org/documentation/adaptivedemux2/
  Source release date      2024-04-09
  Binary package           GStreamer Good Plug-ins source release
  Origin URL               Unknown package origin

  dashdemux2: DASH Demuxer
  hlsdemux2: HLS Demuxer
  mssdemux2: Smooth Streaming demuxer (v2)

  3 features:
  +-- 3 elements
$ ./result/bin/gst-play-1.0 "https://ia803206.us.archive.org/9/items/odnt_20200806/02. Marlena Shaw - California Soul.mp3"
Press 'k' to see a list of keyboard shortcuts.
Now playing https://ia803206.us.archive.org/9/items/odnt_20200806/02. Marlena Shaw - California Soul.mp3
Prerolling...
Redistribute latency...
Redistribute latency...
0:00:45.2 / 0:02:57.6       

```

Reviewed-by: paparodeo <paparodeo@users.noreply.github.com>
