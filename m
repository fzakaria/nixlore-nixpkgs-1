From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: compile with harfbuzz
Date: Mon, 05 Feb 2024 09:22:25 +0000
Message-ID: <283527.c1926542620@nixpkgs.nixlore.dev>
In-Reply-To: <283527@nixpkgs.nixlore.dev>
References: <283527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283527#issuecomment-1926542620
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I want to test that the filter works.

```
$ ffmpeg -f lavfi -i testsrc=duration=10:size=1280x720:rate=30 -c:v libx264 -pix_fmt yuv420p -vf "drawtext=text='I AM TEXT':fontcolor=white:fontsize=192:box=1:boxcolor=black@0.5:boxborderw=5:x=(w-text_w)/2:y=(h-text_h)/2" ftest.mp4
```

Works  `ffmpeg_4-headless`, `ffmpeg_5-headless`, and `ffmpeg_6-headless`.

Without this PR, it fails on 6.
