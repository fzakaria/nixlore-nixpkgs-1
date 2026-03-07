From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Sat, 07 Mar 2026 06:23:24 +0000
Message-ID: <421775.c4015717633@nixpkgs.nixlore.dev>
In-Reply-To: <421775@nixpkgs.nixlore.dev>
References: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-4015717633
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Popping, `Error: 500 Internal Server Error: llama runner process has terminated: exit status 2`, over here when doing `ollama run starcoder2:instruct`

But `gemma3n:e4b` seems to work fine :shrug:

```nix
{ pkgs, ... }:

{
  services.ollama = {
    enable = true;

    package = pkgs.ollama-cuda.override {
      cudaArches = [ "50" ];
    };

    loadModels = [
      "starcoder2:instruct"
      "gemma3n:e4b"
    ];
  };
}
```

Probably not related, maybe, but `nvidia-smi --query-gpu=compute_cap --format=csv` reports `5.0` where as [`ollama/ollama/blob/main/docs/gpu.mdx`](https://github.com/ollama/ollama/blob/main/docs/gpu.mdx) _hints_ that `5.2` is what should be compatible.

Neither set as `cudaArches` value satisfies the `starcoder2:instruct` model though...  Plus, **either** seem to satisfy `gemma3n:e4b` x-}

Not really a big deal for me, but, felt it worth sharing on the off-chance any one else face-planted on models not playing nice with older hardware

## Edits / Updates

### 2026-03-07 18:12 UTC

`ollama ps` be reporting only CPU usage, even with models that do load

Also models that do not load, when `cudaArches` is defined/overridden for `ollama-cuda`, **do** load via CPU when `pkgs.ollama` without overrides defined

So seems something be broken with `ollama-cuda` for NixOS, because Arch (back when I used Arch) had no issues with leveraging GPU compute

### 2026-03-07 18:38 UTC

`ollama ps` now reporting GPU usage :tada:

Turns out trusting CLI output from `nvidia-smi` be the correct thing to do x-) ... and ~~I'll be submitting~~ I've submitted a [PR](https://github.com/ollama/ollama/pull/14696/) to upstream docs

500 server errors still nag at me for `tarcoder2:instruct` but maybe not enough for me to do anything about

### 2026-03-20 21:39 UTC

`ollama ps` now reporting CPU usage only :hankey:

Recent flake update seems to have introduced something that's broken GPU CUDA support, for any that are super curious here's the diff snippet from my `/etc/nixos/flake.lock`

```diff
     "nixpkgs": {
       "locked": {
-        "lastModified": 1771369470,
-        "narHash": "sha256-0NBlEBKkN3lufyvFegY4TYv5mCNHbi5OmBDrzihbBMQ=",
+        "lastModified": 1773646010,
+        "narHash": "sha256-iYrs97hS7p5u4lQzuNWzuALGIOdkPXvjz7bviiBjUu8=",
         "owner": "nixos",
         "repo": "nixpkgs",
-        "rev": "0182a361324364ae3f436a63005877674cf45efb",
+        "rev": "5b2c2d84341b2afb5647081c1386a80d7a8d8605",
         "type": "github"
       },
```

### 2026-03-21 00:52 UTC

Seems [PR#497500](https://github.com/NixOS/nixpkgs/pull/497500/files) bumped the patch version from `0.17.6` to `x.x.7` and something in upstream is what broke GPU/Cuda support (-x

BuUut bumping minor version results in GPU usage :tada:

```nix
{ pkgs, ... }:

{
  services.ollama = {
    enable = true;

    package = (pkgs.ollama-cuda.override {
      cudaArches = [ "50" ];
    }).overrideAttrs (finalAttrs: previousAttrs: rec {
      version = "0.18.2";
      src = previousAttrs.src.override {
        tag = "v${version}";
      };
    });

    loadModels = [
      "qwen3-coder:30b"
      "gemma3n:e4b"
      "qwen3.5:9b"
    ];
  };
}
```
