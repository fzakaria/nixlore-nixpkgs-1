From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] llvmPackages_18: init
Date: Wed, 20 Mar 2024 03:02:45 +0000
Message-ID: <296284.rc1531464093@nixpkgs.nixlore.dev>
In-Reply-To: <296284.rc1531288714@nixpkgs.nixlore.dev>
References: <296284@nixpkgs.nixlore.dev> <296284.rc1531288714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296284#discussion_r1531464093
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch b/pkgs/development/compilers/llvm/18/openmp/gnu-install-dirs.patch
> @@ -0,0 +1,22 @@
> +diff --git a/CMakeLists.txt b/CMakeLists.txt

it is just using `$ORIGIN` in the rpath.
```
$ patchelf --print-rpath libomptarget.so.17
$ORIGIN:/nix/store/fq1h21fddgn18aydi85knvwg7xnjc3iz-openmp-17.0.6/lib:/nix/store/a57hwpz8g9m990sbmlc6ms9v3sjhpn3k-llvm-17.0.6-lib/lib:/nix/store/1rm6sr6ixxzipv5358x0cmaw8rs84g2j-glibc-2.38-44/lib:/nix/store/agp6lqznayysqvqkx4k1ggr8n1rsyi8c-gcc-13.2.0-lib/lib
```
