From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] faiss: 1.7.4 -> 1.8.0
Date: Fri, 26 Jul 2024 15:08:43 +0000
Message-ID: <330191.c2252965866@nixpkgs.nixlore.dev>
In-Reply-To: <330191@nixpkgs.nixlore.dev>
References: <330191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330191#issuecomment-2252965866
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the build failures:
1. `sqlite-vss` fails with `/tmp/nix-build-sqlite-vss-0.1.2.drv-0/source/src/sqlite-vss.cpp:1245:25: error: no type named 'FaissException' in namespace 'faiss'` so it might not be compatible with faiss 1.8.0. According to [upstream](https://github.com/asg017/sqlite-vss):
> sqlite-vss is not in active development. Instead, my effort is now going towards [sqlite-vec](https://github.com/asg017/sqlite-vec), which is a similar vector search SQLite extension, but should be much easier to install and use than sqlite-vss. See [this blog post](https://alexgarcia.xyz/blog/2024/building-new-vector-search-sqlite/index.html) for more info.
2. whisper-ctranslate2 and whisper-ctranslate2.dist fail due to strictly requiring gpytorch 0.11, yet only version 0.12 is available in nixpkgs, this is addressed in #328732
