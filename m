From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: fix build due to openblas update; 1483 -> 1538
Date: Mon, 20 Nov 2023 01:35:27 +0000
Message-ID: <268449.c1818077465@nixpkgs.nixlore.dev>
In-Reply-To: <268449@nixpkgs.nixlore.dev>
References: <268449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268449#issuecomment-1818077465
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elohmeier I had mistakenly assumed that the 64 was revering to pointer size when i made this change -- it doesn't. the 64 refers to the integer size, so `openblas64.pc` is paired with the ILP64 openblas, and `openblas.pc` is paired with the LP64.

is this package trying to use the ILP64 openblas or the LP64 openblas?

the [nix flake](https://github.com/ggerganov/llama.cpp/blob/07178c98e1b61a5e2af39d347add12e7eb9e08e1/flake.nix) also uses the ILP64 openblas -- there was a [comment]( https://github.com/ggerganov/llama.cpp/pull/4134#issuecomment-1817908396)
in my upstream PR which made me think that the LP64 was expected but I think i misunderstood.
