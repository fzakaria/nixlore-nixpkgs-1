From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 4.2.1 -> 4.2.2
Date: Sat, 21 Dec 2024 13:24:10 +0000
Message-ID: <366871.c2558121930@nixpkgs.nixlore.dev>
In-Reply-To: <366871@nixpkgs.nixlore.dev>
References: <366871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366871#issuecomment-2558121930
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The updated `singularity` executable fails to run the image it builds, but the one on release-24.11 does run the new image.

```console
nixpkgs_factor-lang on  build-python-structured-attrs [$] took 1m54s 
❯ nix run github:NixOS/nixpkgs/refs/pull/366871/merge#singularity -- exec $(nix eval github:NixOS/nixpkgs/refs/pull/366871/merge#singularity.tests.image-hello-cowsay.outPath) hello | nix run github:NixOS/nixpkgs/refs/pull/366871/merge#singularity -- exec $(nix eval github:NixOS/nixpkgs/refs/pull/366871/merge#singularity.tests.image-hello-cowsay.outPath) cowsay
error (ignored): error: SQLite database '/home/shamrock/.cache/nix/eval-cache-v5/c0fae9bbfb61f1149c57e9549d0683e7adeafbf6619efe24b5595636f6153c32.sqlite' is busy
error (ignored): error: SQLite database '/home/shamrock/.cache/nix/eval-cache-v5/c0fae9bbfb61f1149c57e9549d0683e7adeafbf6619efe24b5595636f6153c32.sqlite' is busy
FATAL:   While checking image: could not open image /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/"/nix/store/zigigs3gzxq04fgickkr3m0y8qlh4j8p-singularity-image-hello-cowsay.sif": failed to retrieve path for /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/"/nix/store/zigigs3gzxq04fgickkr3m0y8qlh4j8p-singularity-image-hello-cowsay.sif": lstat /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/": no such file or directory
FATAL:   While checking image: could not open image /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/"/nix/store/zigigs3gzxq04fgickkr3m0y8qlh4j8p-singularity-image-hello-cowsay.sif": failed to retrieve path for /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/"/nix/store/zigigs3gzxq04fgickkr3m0y8qlh4j8p-singularity-image-hello-cowsay.sif": lstat /home/shamrock/Projects/NixOS/nixpkgs_factor-lang/": no such file or directory

nixpkgs_factor-lang on  build-python-structured-attrs [$] 
❯ nix run github:NixOS/nixpkgs/release-24.11#singularity exec /nix/store/zigigs3gzxq04fgickkr3m0y8qlh4j8p-singularity-image-hello-cowsay.sif hello
INFO:    Mounting image with FUSE.
WARNING: passwd file doesn't exist in container, not updating
WARNING: group file doesn't exist in container, not updating
Hello, world!
```

Some path expressions seem to be converted to string without interpolation and get written into the image.
