From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] galene-*: init
Date: Wed, 07 May 2025 08:18:30 +0000
Message-ID: <402267.rc2077073459@nixpkgs.nixlore.dev>
In-Reply-To: <402267.patch.512ecb0658c5@nixpkgs.nixlore.dev>
References: <402267@nixpkgs.nixlore.dev> <402267.patch.512ecb0658c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402267#discussion_r2077073459
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/galene.nix b/nixos/tests/galene.nix
> @@ -0,0 +1,229 @@
> [...]
> +                + "-map 0:a -map 1:v " # arrange the output stream to have silent audio & looped video
> +                + "-c:a mp2 " # stream audio codec
> +                + "-c:v libx264 -pix_fmt yuv420p " # stream video codec
> +                + "-f mpegts " # stream format
> +                + "'srt://localhost:${builtins.toString galeneStreamSrtPort}' "
> +                + ">/dev/null 2>&1 &"
> +            )
> +            machine.wait_for_console_text("Setting remote session description")

The stream test currently hangs in this step:
```shellSession
vm-test-run-galene-stream-works> machine: (finished: waiting for Waiting for incoming stream... to appear on console, in 2.42 seconds)
vm-test-run-galene-stream-works> machine: must succeed: ffmpeg -f lavfi -i anullsrc=channel_layout=stereo:sample_rate=48000 -re -loop 1 -i /etc/galene-stream-feed.png -map 0:a -map 1:v -c:a mp2 -c:v libx264 -pix_fmt yuv420p -f mpegts 'srt://localhost:9710' >/dev/null 2>&1 &
vm-test-run-galene-stream-works> machine: (finished: must succeed: ffmpeg -f lavfi -i anullsrc=channel_layout=stereo:sample_rate=48000 -re -loop 1 -i /etc/galene-stream-feed.png -map 0:a -map 1:v -c:a mp2 -c:v libx264 -pix_fmt yuv420p -f mpegts 'srt://localhost:9710' >/dev/null 2>&1 &, in 0.02 seconds)
vm-test-run-galene-stream-works> machine: waiting for Setting remote session description to appear on console
vm-test-run-galene-stream-works> machine # 0:00:03.163041671  1081 0x7f609c000b90 WARN                  srtsrc gstsrtsrc.c:226:gst_srt_src_fill:<source> discont detected 704039256 (expected: 0)
vm-test-run-galene-stream-works> machine # 0:00:03.226735800  1081 0x7f609c001030 WARN            uridecodebin gsturidecodebin.c:1003:unknown_type_cb:<bin> warning: No decoder available for type 'video/x-h264, stream-format=(string)avc, width=(int)400, height=(int)400, framerate=(fraction)25/1, coded-picture-structure=(string)frame, chroma-format=(string)4:2:0, bit-depth-luma=(uint)8, bit-depth-chroma=(uint)8, colorimetry=(string)0:0:0:1, parsed=(boolean)true, alignment=(string)au, profile=(string)high, level=(string)2.1, lcevc=(boolean)false, codec_data=(buffer)01640015ffe1001b67640015acd94190ce9a80810120000003002000000641e2c5b2c001000668ebe3cb22c0fdf8f800'.
vm-test-run-galene-stream-works> machine # 0:00:03.352657949  1081 0x7f609c000de0 WARN                 default gst/parse/grammar.y:950:gst_parse_no_more_pads:<bin> warning: Delayed linking failed.
vm-test-run-galene-stream-works> machine # 0:00:03.354224908  1081 0x7f609c000de0 WARN                 default gst/parse/grammar.y:950:gst_parse_no_more_pads:<bin> warning: failed delayed linking some pad of GstURIDecodeBin named bin to some pad of GstVideoConvert named videoconvert0
vm-test-run-galene-stream-works> machine # [   27.893506] galene[902]: 2025/05/07 08:11:53 Relay test failed: timeout
vm-test-run-galene-stream-works> machine # [   27.894428] galene[902]: 2025/05/07 08:11:53 Perhaps you didn't configure a TURN server?
[1/0/1 built] building vm-test-run-galene-stream-works
```
