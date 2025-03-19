From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium: illegal instruction crash when trying to screen share on wayland+pipewire system
Date: Wed, 19 Mar 2025 07:22:43 +0000
Message-ID: <390975.c2735578847@nixpkgs.nixlore.dev>
In-Reply-To: <390975@nixpkgs.nixlore.dev>
References: <390975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/390975#issuecomment-2735578847
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Which compositor? "Wayland" is too vague.

I think, it doesn't matter as the issue is in chromium+pipewire communication. (My guess is that crash happens somewhere there: [wayland/shared_screencast_stream.cc](https://source.chromium.org/chromium/chromium/src/+/main:third_party/webrtc/modules/desktop_capture/linux/wayland/shared_screencast_stream.cc;l=387?q=SharedScreenCastStreamPrivate))

@s0me1newithhand7s reproduced it on Hyprland, I am using niri.

Screen sharing **works** on aarch64 with niri. Chromium binary contains invalid machine code only on x86_64.
