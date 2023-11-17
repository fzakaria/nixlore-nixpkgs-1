From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Fri, 17 Nov 2023 10:49:06 +0000
Message-ID: <267247.c1816145507@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1816145507
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So tried the proposed approach, but it doesn't work (ignore cuda_compat and show the actual version of the driver, 11.4). I can't see any `libcuda.so` in the `DT_NEEDED` field of `saxpy` or any of its dependencies (that is, any library that is present in the RUNPATH somewhere), which makes me think `libcuda.so` is always `dlopen-ed`, and thus adding it to the propagated build inputs just doesn't have any effect.

I personally don't see an obvious way of enabling cuda_compat without doing something impure such as we do for openGL drivers...
