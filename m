From: "universenox" <universenox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recent update causes VLC to segfault
Date: Thu, 25 Jan 2024 15:49:39 +0000
Message-ID: <283083.c1910480502@nixpkgs.nixlore.dev>
In-Reply-To: <283083@nixpkgs.nixlore.dev>
References: <283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283083#issuecomment-1910480502
X-GitHub-Login: universenox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-env -e` doesn't have any effect. I have installed vlc via home-manager + a flake which sets nixpkgs to the previous commit which might be why. To emulate the intended result(?), I removed vlc from my home manager packages so that `vlc` is not installed. Then I checkout that commit and `nix build -f. vlc` from the nixpkgs repo root and rerun. It still crashes.

Btw I don't really understand how there can be conflicting libraries. Shouldn't I expect an error somewhere during nix evaluation in this case?

The backtrace I get from `coredumpctl gdb` is:
```
(gdb) bt
#0  0x00007f571a880d5d in ff_hwaccel_frame_priv_alloc ()
   from /nix/store/cr87594p5p2lh7va1jghqagpvshqd5kw-ffmpeg-6.1-lib/lib/libavcodec.so.60
#1  0x00007f571a99ae0d in h264_frame_start ()
   from /nix/store/cr87594p5p2lh7va1jghqagpvshqd5kw-ffmpeg-6.1-lib/lib/libavcodec.so.60
#2  0x00007f571a99e9ef in ff_h264_queue_decode_slice ()
   from /nix/store/cr87594p5p2lh7va1jghqagpvshqd5kw-ffmpeg-6.1-lib/lib/libavcodec.so.60
#3  0x00007f571a9a34e7 in h264_decode_frame ()
   from /nix/store/cr87594p5p2lh7va1jghqagpvshqd5kw-ffmpeg-6.1-lib/lib/libavcodec.so.60
#4  0x00007f571ac677db in frame_worker_thread ()
   from /nix/store/cr87594p5p2lh7va1jghqagpvshqd5kw-ffmpeg-6.1-lib/lib/libavcodec.so.60
#5  0x00007f572f921333 in start_thread ()
   from /nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/libc.so.6
#6  0x00007f572f9a3efc in clone3 ()
   from /nix/store/p3jshbwxiwifm1py0yq544fmdyy98j8a-glibc-2.38-27/lib/libc.so.6
   ```
Sorry if this isn't very helpful.
