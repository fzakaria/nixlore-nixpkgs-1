From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tiny-cuda-nn: mark as broken when !cudaSupport
Date: Fri, 04 Apr 2025 22:21:37 +0000
Message-ID: <395593.c2779821261@nixpkgs.nixlore.dev>
In-Reply-To: <395593@nixpkgs.nixlore.dev>
References: <395593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395593#issuecomment-2779821261
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, `nixpkgs-review` indeed sets `allowUnfree = true`, [here](https://github.com/Mic92/nixpkgs-review/blob/df034b59d756e80d30532d0756809d4536307098/nixpkgs_review/buildenv.py#L35).

If CUDA flavors should not be tested by default when running `nixpkgs-review`, then using `broken = !cudaSupport` sounds like the right thing to do. On the other hand, when I post a patch to a package like `torch` that I know may affect CUDA builds, if I just run with the default, then I potentially break CUDA users. In this case, should I run `nixpkgs-review` with and without CUDA enabled, to test both? Or is it an overkill?
