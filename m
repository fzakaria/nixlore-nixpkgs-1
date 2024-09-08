From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vid-stab: unstable-2022-05-30 -> 1.1.1-unstable-2024-06-15, and other enhancements
Date: Sun, 08 Sep 2024 07:22:48 +0000
Message-ID: <340433.c2336578472@nixpkgs.nixlore.dev>
In-Reply-To: <340433@nixpkgs.nixlore.dev>
References: <340433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340433#issuecomment-2336578472
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the aarch64-darwin segfault using [latest trunk build](https://hydra.nixos.org/eval/1808706) on [hydra](https://hydra.nixos.org/jobset/nixpkgs/trunk/).  

```
$ nix shell github:NixOS/nixpkgs/8bcaf56aa3a58c76526947840bb97a67cadcf545#ffmpeg-full
$ ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -vf vidstabdetect -f null -
$ ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -vf vidstabtransform,unsharp=5:5:0.8:3:3:0.4 /tmp/out_stabilized.mp4
# segfault
```

But it works fine if the video is pre-generated:

```
$ ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 /tmp/input.mp4
$ ffmpeg -i /tmp/input.mp4 -vf vidstabdetect -f null -
$ ffmpeg -i /tmp/input.mp4 -vf vidstabtransform,unsharp=5:5:0.8:3:3:0.4 /tmp/out_stabilized.mp4
# no segfault
```

The final out_stabilized.mp4 looks good.

On the other hand, the segfault does not happen on a slightly older nixpkgs:

```
$ nix shell github:NixOS/nixpkgs/a04eac9c5aa7f82e02d6e9e0b203b6eb5704c141#ffmpeg-full
$ ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -vf vidstabdetect -f null -
$ ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -vf vidstabtransform,unsharp=5:5:0.8:3:3:0.4 /tmp/out_stabilized.mp4
# no segfault, unexpected result
```

But the final out_stabilized.mp4 is totally black.

The two build use the same ffmpeg version 6.1.1 and vid-stab unstable-2022-05-30, the segfault should be caused by other external changes?

Vidstab on ffmpeg is designed to run 2 passes on the same video, so I think the correct way to test it is to run it on the same (pre-generated) video.
