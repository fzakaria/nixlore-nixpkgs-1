From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llama-cpp: merge upstream changes
Date: Thu, 28 Mar 2024 15:10:58 +0000
Message-ID: <299271.c2025462639@nixpkgs.nixlore.dev>
In-Reply-To: <299271@nixpkgs.nixlore.dev>
References: <299271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299271#issuecomment-2025462639
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol I took a look at the changes, but I'm afraid I can't offer much insight, as I'm not familiar with llama-cpp (the nix package, the flake, nor the project itself). If you want me to try to figure something specific out, you'll need to be more detailed about what you actually want me to do.

The only thing I noticed is that a version update is probably necessary.
[The pr](https://github.com/ggerganov/llama.cpp/pull/6299) renaming `LLAMA_CUBLAS` to `LLAMA_CUDA` is newer than [`release b2481`](https://github.com/ggerganov/llama.cpp/releases/tag/b2481), which is the version currently used in the nix package. So, `LLAMA_CUDA` probably won't have any effect due to being used with an outdated version of llama-cpp that hasn't yet renamed the environment variable.
`LLAMA_METAL_EMBED_LIBRARY` probably doesn't have this problem, since [the pr](https://github.com/ggerganov/llama.cpp/pull/5604) adding support for it is older than `release b2481`.
