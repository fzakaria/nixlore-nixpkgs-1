From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igir: use autoPatchelfHook
Date: Wed, 10 Jan 2024 15:54:12 +0000
Message-ID: <279842.c1885125071@nixpkgs.nixlore.dev>
In-Reply-To: <279842@nixpkgs.nixlore.dev>
References: <279842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279842#issuecomment-1885125071
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a correct fix. The build output does not reference p7zip.

```
❯ nix path-info -Srh ./result
/nix/store/i93s7xxblavsacpy82zdbn4kplsyq48l-libunistring-1.1       1.8M
/nix/store/ji01n9vinnj22nbrb86nx8a1ssgpilx8-libidn2-2.3.4          2.1M
/nix/store/ldrslljw4rg026nw06gyrdwl78k77vyq-xgcc-12.3.0-libgcc   139.1K
/nix/store/9y8pmvk8gdwwznmkzxa6pwyah52xy3nk-glibc-2.38-27         31.1M
/nix/store/l3lhzwrfgzncjj1z4wyq6kkrp6czx5qp-gcc-12.3.0-libgcc    139.1K
/nix/store/dghjv6hfz0s0z4kffa5ahyw2mhp79215-gcc-12.3.0-lib        38.8M
/nix/store/42xvz6zy0n46ihc4qbz3swmphrnnl7j5-gmp-with-cxx-6.3.0    39.5M
/nix/store/c7rf6w8xvxc4423m9rsgq5nsqhknshvy-openssl-3.0.12        37.3M
/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21          32.6M
/nix/store/sr9ka27mzwb3mpvmh1k9180k9rrzlrky-openssl-3.0.12-bin    39.8M
/nix/store/7yx2i1wm89zhypky0l0lmmpl10yf0bh7-openssl-3.0.12-dev    41.7M
/nix/store/v3kjfcaysin90dqyna1rwgnxsf3pg7fz-attr-2.5.1            31.2M
/nix/store/7zqx95qyg38fic8mzk0nxz06ag3jkh12-acl-2.3.1             31.3M
/nix/store/l77dphhwcw7j5k5kqxw1rqxbvhszgaw7-icu4c-73.2            78.0M
/nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4         41.1M
/nix/store/9dhsn7y43f0s1vvxwby671n9qb8ab4vm-icu4c-73.2-dev        85.8M
/nix/store/lprrvg44cyn9ajpq77lh7rlnp4kzdqzs-zlib-1.3              31.2M
/nix/store/fak09pxs42fqcgngf2yznw83f88kmw7s-zlib-1.3-dev          31.3M
/nix/store/p4x3hr44ah240zascb7ygk4m5b6sbrnx-libuv-1.47.0          31.3M
/nix/store/v0r02wg7qbxchccl81k1x1srxg9nb9ib-libuv-1.47.0-dev      31.4M
/nix/store/yc5bicc5zs5czjp5q5aygz79km84rmd4-nodejs-20.10.0       160.7M
/nix/store/qcav845wwqj12sjla9zfx7hjn83laf3j-igir-2.2.1           201.9M
```
