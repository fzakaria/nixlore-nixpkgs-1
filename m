From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: 3.0.2 -> 3.1.0
Date: Sat, 24 Feb 2024 07:45:13 +0000
Message-ID: <291010.r1899235011@nixpkgs.nixlore.dev>
In-Reply-To: <291010@nixpkgs.nixlore.dev>
References: <291010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291010#pullrequestreview-1899235011
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Ooops. nvtop-intel doesn't build
```
/build/source/src/extract_gpuinfo_panfrost.c:24:10: fatal error: xf86drm.h: No such file or directory
   24 | #include <xf86drm.h>
```
Lookgs like build fails because of bunch of additional mobile gpu architectures were added, and they are not accounted in our build flags on/off switches
