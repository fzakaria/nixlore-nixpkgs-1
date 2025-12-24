From: "Al2Klimov" <Al2Klimov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama-cuda: works with only subset of GPU CUDA architectures supported by ollama, not documented anywhere
Date: Wed, 24 Dec 2025 13:29:09 +0000
Message-ID: <421775.c3689793418@nixpkgs.nixlore.dev>
In-Reply-To: <421775@nixpkgs.nixlore.dev>
References: <421775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421775#issuecomment-3689793418
X-GitHub-Login: Al2Klimov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 1900061746c1fcf43b5aebd5d912c82ceba56e6a, it's actually:

```nix
  services.ollama = {
    enable = true;
    acceleration = "cuda";
    package = pkgs.ollama-cuda.override {
      # nvidia-smi --query-gpu=compute_cap --format=csv
      cudaArches = [ "61" ];
    };
  };
```
