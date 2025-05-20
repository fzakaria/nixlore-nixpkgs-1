From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] flashinfer: init at 0.2.5
Date: Tue, 20 May 2025 18:07:39 +0000
Message-ID: <408555.c2895375659@nixpkgs.nixlore.dev>
In-Reply-To: <408555@nixpkgs.nixlore.dev>
References: <408555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408555#issuecomment-2895375659
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall you're on the right track!

A note on building CUDA-enabled packages with Nixpkgs: CUDA support isn't enabled by default. In order to configure Nixpkgs to build packages with CUDA, make sure that you've got something like
```nix
{
  allowUnfree = true;
  cudaSupport = true;
  cudaCapabilities = [ "8.9" ];
}
```
in `~/.config/nixpkgs/config.nix` and that you're building with `--impure` (so Nix can find and use that file to provide arguments when importing Nixpkgs). You should change `cudaCapabilities` to whichever GPUs you want to target -- just be aware that the more of them you specify, the longer builds take (and the larger the resulting binaries are); you can find a mapping here: https://developer.nvidia.com/cuda-gpus. Above, 8.9 corresponds to a the Ada architecture.

Likewise for `nixpkgs-review` to build CUDA packages, you'll need to use pass extra arguments like `--extra-nixpkgs-config "$(<~/.config/nixpkgs/config.nix)"` (assuming you use Bash).
