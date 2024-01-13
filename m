From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nv-codec-headers: 12.0.16.0 -> 12.1.14.0, ffmpeg: 6.0 -> 6.1, jellyfin-ffmpeg: 6.0-7 -> 6.0.1-1
Date: Sat, 13 Jan 2024 23:01:22 +0000
Message-ID: <271905.c1890788920@nixpkgs.nixlore.dev>
In-Reply-To: <271905@nixpkgs.nixlore.dev>
References: <271905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271905#issuecomment-1890788920
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not familiar with the stability of these packages across minor version bumps, but is this backportable to 23.11? `punes` on current 23.11 segfaults on startup:
>
> ```
> Thread 1 ".punes-wrapped" received signal SIGSEGV, Segmentation fault.
> 0x00007ffff5a50147 in av_fifo_read () from /nix/store/dkxlgdrafqv3r91w8mfm06zvp7m24xj5-ffmpeg-6.0-lib/lib/libavutil.so.58
> (gdb) bt
> #0  0x00007ffff5a50147 in av_fifo_read () from /nix/store/dkxlgdrafqv3r91w8mfm06zvp7m24xj5-ffmpeg-6.0-lib/lib/libavutil.so.58
> #1  0x00007ffff5cac3c2 in reorder_queue_flush () from /nix/store/dkxlgdrafqv3r91w8mfm06zvp7m24xj5-ffmpeg-6.0-lib/lib/libavcodec.so.60
> #2  0x00007ffff5cae0d1 in ff_nvenc_encode_close () from /nix/store/dkxlgdrafqv3r91w8mfm06zvp7m24xj5-ffmpeg-6.0-lib/lib/libavcodec.so.60
> #3  0x00007ffff5c7ecca in avcodec_close () from /nix/store/dkxlgdrafqv3r91w8mfm06zvp7m24xj5-ffmpeg-6.0-lib/lib/libavcodec.so.60
> #4  0x00007ffff5c7ee34 in avcodec_open2[cold] () from /nix/store/dkxlgdrafqv3r91w8mfm06zvp7m24xj5-ffmpeg-6.0-lib/lib/libavcodec.so.60
> #5  0x0000000000567176 in recording_init () at /build/source/src/core/recording.c:206
> #6  0x0000000000454c3d in main (argc=<optimized out>, argv=0x7fffffffc978) at /build/source/src/core/main.c:95
> ```
>
> Cherry-picking this merge onto `nixos-23.11` fixes the crash locally.

I think they don't bump versions on stable releases, maybe @Atemu can give a way.
