From: "athre0z" <athre0z@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Mon, 12 Feb 2024 21:04:43 +0000
Message-ID: <283083.c1939578849@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1939578849
X-GitHub-Login: athre0z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my system ffmpeg attempts to use VAAPI, fails, falls back to VDPAU, succeeds to initialize the HW decoder using Nvidia's VDPAU driver and then ends up crashing here:

https://github.com/FFmpeg/FFmpeg/blob/d4ff0020b40b524a490cf62eccbd3a318f4c0e58/libavcodec/decode.c#L1848

because `avctx->hw_frames_ctx` is `NULL`. This code for this function has changed quite a bit on master, adding a NULL check among other things, as part of this commit here:

https://github.com/FFmpeg/FFmpeg/commit/e9c93009fc34ca9dfcf0c6f2ed90ef1df298abf7

So it seems like this has been fixed upstream already. I'll try cherry-picking that patch.
