From: "rostby" <rostby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aonsoku: init at 0.8.3
Date: Thu, 27 Feb 2025 15:04:41 +0000
Message-ID: <385245.c2688229849@nixpkgs.nixlore.dev>
In-Reply-To: <385245@nixpkgs.nixlore.dev>
References: <385245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385245#issuecomment-2688229849
X-GitHub-Login: rostby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I had to add a fhs to get it to work
> 
> Could you elaborate a bit more, any reason as to why you'd need the fhs env?

kept getting missing audiosink & autoaudiosink
```
{
  buildFHSEnv,
  aonsoku-unwrapped,
  extraPkgs ? pkgs: [],
  extraLibraries ? pkgs: [],
}:
buildFHSEnv {
  name = "aonsoku";

  runScript = "Aonsoku";

  targetPkgs = pkgs:
    with pkgs;
      [
        aonsoku-unwrapped

      ]
      ++ extraPkgs pkgs;

  multiPkgs = let

    gstreamerDeps = pkgs:
      with pkgs.gst_all_1; [
        gstreamer
        gst-plugins-base
        gst-plugins-good
        gst-plugins-ugly
        gst-plugins-bad
        gst-libav
      ];
  in
    pkgs:
      with pkgs;
        [
          alsa-lib
          alsa-plugins
          bash
          cabextract
          cairo
          coreutils
          cups
          dbus
          freealut
          freetype
          fribidi
          giflib
          glib
          gnutls
          gtk3
          icu
          lcms2
          libevdev
          libgcrypt
          libGLU
          libglvnd
          libgpg-error
          libgudev
          libjpeg
          libkrb5
          libmpeg2
          libogg
          libopus
          libpng
          libpulseaudio
          libselinux
          libsndfile
          libsoup_2_4
          libtheora
          libtiff
          libunwind
          libusb1
          libv4l
          libva
          libvdpau
          libvorbis
          libvpx
          libwebp
          libxkbcommon
          libxml2
          mpg123
          ncurses
          ocl-icd
          openal
          openldap
          openssl
          pango
          pipewire
          samba4
          sane-backends
          SDL2
          speex
          sqlite
          udev
          unixODBC
          util-linux
          v4l-utils
          vulkan-loader
          wayland
          zlib
        ]
        ++ gstreamerDeps pkgs
        ++ extraLibraries pkgs;

}
```
