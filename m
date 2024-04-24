From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgp: 1.15.1 -> 2.0
Date: Wed, 24 Apr 2024 21:32:51 +0000
Message-ID: <278232.c2075885732@nixpkgs.nixlore.dev>
In-Reply-To: <278232@nixpkgs.nixlore.dev>
References: <278232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278232#issuecomment-2075885732
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW (after manually `chmod`'ing the `/sys/class/drm/card1/` file mentioned inthhe script) I managed to get a capture from vkcube running with RADV:

```
MESA_VK_TRACE=rmv,rgp,rra MESA_VK_TRACE_FRAME=100 vkcube
```

The rmv trace still failed, presumably because of the `/sys/kernel/tracing` issues, but rgp worked and rra worked on another application I tried (that actually uses ray tracing).
