From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocmPackages: drop symlinks & split outputs
Date: Mon, 20 Oct 2025 21:16:38 +0000
Message-ID: <276846.c3423751649@nixpkgs.nixlore.dev>
In-Reply-To: <276846@nixpkgs.nixlore.dev>
References: <276846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276846#issuecomment-3423751649
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge do you consider sizes acceptable now?

```
$ nix build --refresh github:nixos/nixpkgs/master#llama-cpp-rocm --print-out-paths | xargs nix path-info --human-readable --closure-size --recursive | grep G'$'
/nix/store/kwanh598ci9b2alp1lqpxkmd305mdp8n-hipblaslt-6.5-unstable-2025-08-21              1.8G
/nix/store/smy4a23mx4zzyvhrwfksdp2p8ffqh3qf-rocblas-6.4.3                                  4.0G
/nix/store/i6275r8zbis10jk8cg7jvmwk929v3s2l-rocsolver-6.4.3                                4.1G
/nix/store/yvx3nzwq5hn9xizyqj5xjhj56bj1x8ja-hipblas-6.4.3                                  4.1G
/nix/store/hz1dz57qwq9dzmlwmsvy163ay64j66lc-llama-cpp-6782                                 4.2G
$ nix path-info --size --recursive github:nixos/nixpkgs/master#ollama-rocm -h | sort -rhk2
/nix/store/smy4a23mx4zzyvhrwfksdp2p8ffqh3qf-rocblas-6.4.3                                  1.7G
/nix/store/kwanh598ci9b2alp1lqpxkmd305mdp8n-hipblaslt-6.5-unstable-2025-08-21           1003.2M
/nix/store/vddkdm8mxpisxrafhmm88myd6a6051ms-clang-19.0.0-rocm-lib                        153.2M
/nix/store/i6275r8zbis10jk8cg7jvmwk929v3s2l-rocsolver-6.4.3                              138.4M
/nix/store/7n121kl2dk7av01crqf665y229vpysqs-llvm-19.0.0-rocm-lib                         115.7M
/nix/store/hkav6xj68i43bbys1sfzxb6dv4fxc2hh-rocsparse-6.4.3                              112.0M
/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7                               106.3M
/nix/store/hd4lwgnfag8x8b8kir69lw2qhq8vhx2n-ollama-0.12.5                                105.6M
…
$ nix path-info --closure-size github:nixos/nixpkgs/master#ollama-rocm -h
/nix/store/hd4lwgnfag8x8b8kir69lw2qhq8vhx2n-ollama-0.12.5          4.3G
```
