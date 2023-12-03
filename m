From: "rhododendrox" <rhododendrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Sun, 03 Dec 2023 16:43:06 +0000
Message-ID: <269415.c1837534652@nixpkgs.nixlore.dev>
In-Reply-To: <269415@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#issuecomment-1837534652
X-GitHub-Login: rhododendrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using this command but I'm having no luck in trying to make this work.
```bash
ffmpeg -init_hw_device vulkan -i input.mp4 \
-vf hwupload,libplacebo=w=1440:h=1440:upscaler=ewa_lanczos:downscaler=mitchell:format=yuv420p,hwdownload,format=yuv420p \
-c:v libx264 -c:a copy output.mkv
```
Libplacebo throws an error about my gpu not having a certain feature even though it does.
It might be consequence of my gpu being from nvidia.

But I have good news too, I built ffmpeg version 6.1, tried one more time and I can confirm that it works.
So even if I can't get version 6.0(.1) to work, we can wait for ffmpeg 6.1 and then merge.
