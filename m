From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_46_=E2=86=92_47?=
Date: Sun, 13 Oct 2024 22:40:49 +0000
Message-ID: <333911.c2409233470@nixpkgs.nixlore.dev>
In-Reply-To: <333911@nixpkgs.nixlore.dev>
References: <333911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333911#issuecomment-2409233470
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is weird that it requires `gst-plugins-bad` – it was previously also using animated WebP images. Even weirder is that there are no relevant warnings in the console. Comparing the outputs of running `gnome-control-center` with `GST_DEBUG="*:3"`, the only significant thing I see is that with `bad`, a warning changes:
```patch
-FIXME  [00m [00m        videodecoder gstvideodecoder.c:1193:gst_video_decoder_drain_out:<vp9dec7>[00m Sub-class should implement drain()
+FIXME  [00m [00m        videodecoder gstvideodecoder.c:1193:gst_video_decoder_drain_out:<maindec>[00m Sub-class should implement drain()
+FIXME  [00m [00m        videodecoder gstvideodecoder.c:1193:gst_video_decoder_drain_out:<alphadec>[00m Sub-class should implement drain()
```
So possibly, it is using https://gstreamer.freedesktop.org/documentation/codecalpha/vp9alphadecodebin.html?gi-language=c from `bad`.
