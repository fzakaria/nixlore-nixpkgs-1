From: "conorslater" <conorslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ollama` raises `cudaSetDevice err: 35` on startup
Date: Sat, 19 Oct 2024 11:09:31 +0000
Message-ID: <349617.c2423765759@nixpkgs.nixlore.dev>
In-Reply-To: <349617@nixpkgs.nixlore.dev>
References: <349617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349617#issuecomment-2423765759
X-GitHub-Login: conorslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Workaround
As workaround I was able to get `ollama` to find the correct libraries by explicity adding the paths to the `/nix/store/j2anhzdlxhq32fy8vyjxhxybj72x5vzg-nvidia-x11-560.35.03-6.11.3/lib/libcuda.so.560.35.03` and `/nix/store/xf840cn28hyb8nnhn7qkgmdvsngjk79i-cuda_cudart-12.4.99-lib/lib/libcudart.so.12.4.99` to the systemd config for `ollama`:

```
systemd.services.ollama = {
serviceConfig = {

    Environment = [
    "LD_LIBRARY_PATH=/nix/store/j2anhzdlxhq32fy8vyjxhxybj72x5vzg-nvidia-x11-560.35.03-6.11.3/lib:/nix/store/xf840cn28hyb8nnhn7qkgmdvsngjk79i-cuda_cudart-12.4.99-lib/lib"
    "OLLAMA_DEBUG=1"
    ];
};
```
