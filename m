From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python312Packages.torch[-bin]: 2.5.1 -> 2.6.0
Date: Mon, 31 Mar 2025 13:47:15 +0000
Message-ID: <377785.c2766293370@nixpkgs.nixlore.dev>
In-Reply-To: <377785@nixpkgs.nixlore.dev>
References: <377785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377785#issuecomment-2766293370
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I was able to hit other issues on aarch64-linux with my fix. It seems that changing stdenv to gcc13Stdenv only on few packages does not help. We would need to recompile all python3Packages with GCC13 I think 😢 

I am marking torch as broken on aarch64-linux for now (d41b4399cb2edf011e874a34125ef7e394ff2a01).

I think we would need to wait for the GCC 14 update in https://github.com/NixOS/nixpkgs/pull/393857 and hope this fixes the segfault during the compilation. I am going to try this now.
