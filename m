From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mumble: crash on launch (missing paths/libs?)
Date: Mon, 31 Mar 2025 18:52:08 +0000
Message-ID: <392992.c2767117975@nixpkgs.nixlore.dev>
In-Reply-To: <392992@nixpkgs.nixlore.dev>
References: <392992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/392992#issuecomment-2767117975
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the log output I get when running with X11:
```
[root@nixos:~]# nix run nixpkgs-unstable#mumble
<X>2025-03-31 18:50:35.137 Loading settings from "/root/.config/Mumble/Mumble/mumble_settings.json"
<W>2025-03-31 18:50:35.162 ALSAInit: No cards found, not initializing
<X>2025-03-31 18:50:35.167 PipeWire 1.4.1 from libpipewire-0.3.so
<D>2025-03-31 18:50:35.173 PulseAudio 17.0.0 from libpulse.so
<W>2025-03-31 18:50:35.177 PulseAudio: Connection failure: Connection refused
<W>2025-03-31 18:50:35.179 Theme: "Mumble"
<W>2025-03-31 18:50:35.179 Style: "Lite"
<W>2025-03-31 18:50:35.179 --> qss: ":themes/Default/Lite.qss"
<W>2025-03-31 18:50:35.180 Locale is "en_US" (System: "en_US")
<W>2025-03-31 18:50:35.399 Database SQLite: "3.48.0"
<W>2025-03-31 18:50:35.426 Updating application palette
<W>2025-03-31 18:50:35.800 GlobalShortcutX: Using XI2 2.4
<W>2025-03-31 18:50:35.889 QMetaObject::connectSlotsByName: No matching signal for on_qtvUsers_customContextMenuRequested(QPoint,bool)
<W>2025-03-31 18:50:35.889 QMetaObject::connectSlotsByName: No matching signal for on_muteCuePopup_triggered()
<W>2025-03-31 18:50:35.989 qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
<W>2025-03-31 18:50:36.163 AudioInput: Opus encoder set for high quality speech
<W>2025-03-31 18:50:36.163 AudioInput: 40000 bits/s, 48000 hz, 480 sample
<W>2025-03-31 18:50:36.192 Zeroconf: Third-party browser API reports error -65537
<W>2025-03-31 18:50:36.196 qglx_findConfig: Failed to finding matching FBConfig for QSurfaceFormat(version 2.0, options QFlags<QSurfaceFormat::FormatOption>(), depthBufferSize -1, redBufferSize 1, greenBufferSize 1, blueBufferSize 1, alphaBufferSize -1, stencilBufferSize -1, samples -1, swapBehavior QSurfaceFormat::SingleBuffer, swapInterval 1, colorSpace QSurfaceFormat::DefaultColorSpace, profile  QSurfaceFormat::NoProfile)
```
Perhaps someone can confirm what they see when running under Wayland?

This is probably not enough evidence yet, but it may be that those database missing outputs are not normal.
