From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libsForQt5.qt5.qtwebengine on aarch64-darwin
Date: Mon, 05 Aug 2024 14:48:13 +0000
Message-ID: <332495.c2269260351@nixpkgs.nixlore.dev>
In-Reply-To: <332495@nixpkgs.nixlore.dev>
References: <332495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332495#issuecomment-2269260351
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
  qmakeFlags = [ "--" "-system-ffmpeg" ]
    ++ lib.optional (pipewireSupport && stdenv.buildPlatform == stdenv.hostPlatform) "-webengine-webrtc-pipewire"
    ++ lib.optional enableProprietaryCodecs "-proprietary-codecs";
```

```
emily@yuyuko ~/D/qtwebengine ((v5.15.17-lts))> rg system-ffmpeg
src/buildtools/configure.json
662:        "webengine-system-ffmpeg": {
786:            "condition": "features.webengine-system-ffmpeg && !libs.webengine-ffmpeg-support",
838:                        "webengine-system-ffmpeg",

src/buildtools/config/linux.pri
93:        !qtConfig(webengine-system-ffmpeg) {

src/core/configure.json
17:            "webengine-ffmpeg": { "type": "enum", "name": "webengine-system-ffmpeg", "values": { "system": "yes", "qt": "no" } },
34:            "ffmpeg": { "type": "enum", "name": "webengine-system-ffmpeg", "values": { "system": "yes", "qt": "no" } },
222:            "condition": "config.linux && features.webengine-embedded-build && !features.webengine-system-ffmpeg && arch.arm && !features.webengine-arm-thumb",

src/core/config/linux.pri
43:    qtConfig(webengine-system-ffmpeg):   gn_args += use_system_ffmpeg=true
```

I guess we need to patch the build system to allow using the system FFmpeg on macOS too? 🤔
