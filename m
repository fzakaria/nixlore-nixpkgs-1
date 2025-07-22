From: "evq" <evq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Tue, 22 Jul 2025 07:14:41 +0000
Message-ID: <421775.c3101389617@nixpkgs.nixlore.dev>
In-Reply-To: <421775@nixpkgs.nixlore.dev>
References: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-3101389617
X-GitHub-Login: evq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

++ on lame error messaging and poor defaults.

i would default to cuda compute 6.0 and up at the very least. ( p100, p40, 1070/1080 are all pretty popular budget cards for llm inference. ) at that point though, might as well build for all cuda compute versions to reduce confusion - not like you're saving significant build time if you're already building for 7 different compute versions.

re: workaround - seems like you'd be better off setting `cudaArches`:
``` 
ollama = pkgs-unstable.ollama.override {
  cudaArches = [
    "61"
  ];
};
```
