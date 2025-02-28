From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Fri, 28 Feb 2025 20:59:36 +0000
Message-ID: <367695.c2691536216@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2691536216
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 🤣... now that you mention it, I did notice the system over 80GB of my 128GB of mem in btop at one point. I didn't see how high it got before it finally died, if I have another go I'll try to track that.

use zram swap, limit jobs count and core count in nix settings, the higher the parallelism, the more ram it needs. Use remote builders to speed things up. In my experiments, a 128Gb machine should be limited to 24-28 cores with zram on in order to be able to finish the build.

On how high it might get... While running with 64 cores it ate 230Gb. This might also help (add your VRAM as a swap, it's very efficient):

```
modprobe phram phram=swap,0xa0fa000000,40000Mi

modprobe mtdblock
mkswap /dev/mtdblock0
swapon /dev/mtdblock0 -p 10
```

There is a neat calculator on this page: https://www.foroelectro.net/english-f34/using-excess-video-memory-as-swap-in-linux-t497.html but essentially you just have to sum two numbers. Source: https://wiki.archlinux.org/title/Swap_on_video_RAM

Test your swap before you build, otherwise there might be nasty surprises. Turn off swaps on your nvme/ssd, if you leave them on, that almost guarantees 12309-ish freeze.
