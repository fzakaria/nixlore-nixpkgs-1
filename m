From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2026.01.12 -> 2026.12.04
Date: Sat, 12 Dec 2026 12:38:24 +0000
Message-ID: <598370.r6312870016@nixpkgs.nixlore.dev>
In-Reply-To: <598370@nixpkgs.nixlore.dev>
References: <598370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598370#pullrequestreview-6312870016
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look reasonable. No new build failures.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598370`
Commit: `cf51f949c65381404ec33231d673a3b0124bfb9f`

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- camera-streamer
- kphotoalbum

  ✅ 82 packages built:

- arcan
- arcan-all-wrapped
- arcan-wrapped
- cantata
- castero
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kdePackages.elisa
- kdePackages.kasts
- kdePackages.phonon-vlc
- libvlc
- libvlcpp
- live555
- megaglest
- mfaomp
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-aitum-stream-suite
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-bilibili-stream
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-plugin-countdown
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-wayland-hotkeys
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- pipeworld-wrapped
- prio-wrapped
- pympress
- python313Packages.python-vlc
- python314Packages.python-vlc
- reaper
- vlc
- vlc-bittorrent
- xarcan

---

camera-streamer
<pre>/nix/store/83w71hg4x8bpk96xcklvxkqh7fm1qvp4-libcamera-0.8.0-dev/include/libcamera/libcamera/controls.h:491:20:   required from &#x27;std::optional&lt;_Tp&gt; libcamera::ControlList::get(const libcamera::Control&lt;T&gt;&amp;) const [with T = long int]&#x27;
  491 |                 return val.get&lt;T&gt;();
      |                        ~~~~~~~~~~^~
device/libcamera/buffer.cc:150:17:   required from here
  149 |   std::optional&lt;int64_t&gt; sensor_timestamp((*bufp)-&gt;libcamera-&gt;request-&gt;metadata().
      |                                           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  150 |     get&lt;int64_t&gt;(libcamera::controls::SensorTimestamp));
      |     ~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/83w71hg4x8bpk96xcklvxkqh7fm1qvp4-libcamera-0.8.0-dev/include/libcamera/libcamera/controls.h:223:57: error: &#x27;data&#x27; was not declared in this scope; did you mean &#x27;std::data&#x27;?
  223 |                 return *reinterpret_cast&lt;const T *&gt;(data().data());
      |                                                     ~~~~^~
      |                                                     std::data
In file included from /nix/store/l5lz375sflqdb93wakv27j5d0lrx6flh-gcc-16.2.0/include/c++/16.2.0/map:67,
                 from /nix/store/83w71hg4x8bpk96xcklvxkqh7fm1qvp4-libcamera-0.8.0-dev/include/libcamera/libcamera/controls.h:11:
/nix/store/l5lz375sflqdb93wakv27j5d0lrx6flh-gcc-16.2.0/include/c++/16.2.0/bits/range_access.h:356:5: note: &#x27;std::data&#x27; declared here
  356 |     data(initializer_list&lt;_Tp&gt; __il) noexcept
      |     ^~~~
make[1]: *** [Makefile:114: device/libcamera/buffer.o] Error 1
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:75: all] Error 2</pre>

kphotoalbum
<pre>/build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp:63:36: warning: ignoring return value of ‘bool QTemporaryFile::open()’, declared with attribute ‘nodiscard’ [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   63 |     m_tmpFileForThumbnailView-&gt;open();
      |     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~
In file included from /nix/store/mzap3gvygi2nl9z6k8mwysifjza2l6n3-qtbase-6.12.0/include/QtCore/QTemporaryFile:1,
                 from /build/kphotoalbum-6.1.0/Utilities/ToolTip.cpp:16:
/nix/store/mzap3gvygi2nl9z6k8mwysifjza2l6n3-qtbase-6.12.0/include/QtCore/qtemporaryfile.h:52:32: note: declared here
   52 |     QFILE_MAYBE_NODISCARD bool open() { return open(QIODevice::ReadWrite); }
      |                                ^~~~
[100%] Building CXX object CMakeFiles/kphotoalbum.dir/kphotoalbum_autogen/EWIEGA46WW/qrc_kphotoalbum.cpp.o
In file included from /build/kphotoalbum-6.1.0/Viewer/PhononDisplay.cpp:35:
/nix/store/6if11zc92yma0jsyd4s94lyd2fqwk073-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:17: error: ‘AspectRatio’ has not been declared
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                 ^~~~~~~~~~~
/nix/store/6if11zc92yma0jsyd4s94lyd2fqwk073-phonon-4.12.0-dev/include/phonon4qt6/phonon/videowidget.h:58:38: error: expected ‘;’ at end of member declaration
   58 |         Q_ENUMS(AspectRatio ScaleMode)
      |                                      ^
      |                                       ;
make[2]: *** [CMakeFiles/kphotoalbum.dir/build.make:3342: CMakeFiles/kphotoalbum.dir/Viewer/PhononDisplay.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:615: CMakeFiles/kphotoalbum.dir/all] Error 2
make: *** [Makefile:139: all] Error 2</pre>
