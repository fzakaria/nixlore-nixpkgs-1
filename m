From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lomiri.lomiri-thumbnailer (after gst-plugins-bad bump)
Date: Fri, 18 Apr 2025 22:07:38 +0000
Message-ID: <399599.c2816268226@nixpkgs.nixlore.dev>
In-Reply-To: <399599@nixpkgs.nixlore.dev>
References: <399599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399599#issuecomment-2816268226
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue seems to be with [this `gstreamer` PR](https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/7330) that has made it into the latest `gst-plugins-bad` release. Building without `-Dlcevcdecoder=disabled` somehow produces a setup where the openh264 plugin cannot be found anymore?

The PR adds a new H.264 de-/encoder, so maybe something's broken there? But trying to replicate the pipeline from the code with `gst-launch-1.0` (emphasis on trying, as I've never used this CLI before & can't figure out how to set some properties properly) gives no issues:
```
gst-launch-1.0 playbin uri=file:///nix/store/m1amdr0nhhbisl68bn22f9q543dgsbrp-source/tests/media/testvideo.mp4 audio-sink=fakesink video-sink=fakesink flags=audio+video
```
(with `GST_PLUGIN_SYSTEM_PATH_1_0` set up accordingly ofc)

What works, is providing `gst_all_1.gst-libav` in `buildInputs`, so the process can fall back on using FFmpeg for decoding. I'm unsure if this is really a solution though, since I can't tell whose code is broken here...
