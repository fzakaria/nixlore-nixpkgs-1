From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-io-dkms: 1.0.2 -> 1.0.4
Date: Fri, 18 Oct 2024 02:20:48 +0000
Message-ID: <349436.rc1805742116@nixpkgs.nixlore.dev>
In-Reply-To: <349436.rc1805717585@nixpkgs.nixlore.dev>
References: <349436@nixpkgs.nixlore.dev> <349436.rc1805717585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349436#discussion_r1805742116
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-io/default.nix b/pkgs/os-specific/linux/system76-io/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, kernel }:
>  let
> -  version = "1.0.2";
> +  version = "1.0.4";
>    sha256 = "sha256-DWUjQmoojkzFv1p4Xyt0kOwwqQ216ocO5yR/ujhhMPA=";

Sooo the build worked:

```
aaronh@drack:~/Projects/NixOS/nixpkgs$ nix-build . -QA linuxPackages.system76-io --no-out-link
this derivation will be built:
  /nix/store/iy5pvr57bir5dkgiyhfg529w61f6525s-system76-io-module-1.0.4-6.6.56.drv
these 11 paths will be fetched (255.03 MiB download, 871.71 MiB unpacked):
  /nix/store/wxgwfw64c1rmsi8nhdb0dz8s4haycj6b-elfutils-0.191-bin
  /nix/store/5zc6x2aylvgzi32qna61fshgi6abgvmx-elfutils-0.191-dev
  /nix/store/qswh3390mf0shsrbq54md3l8w3jxxcfd-getopt-1.1.6
  /nix/store/bbcq7nbvp2wqdjm1j2qxqlmpm3maqnx5-libffi-3.4.6
  /nix/store/9dvhqgc1bqsq7xf8x6bhl7gf65zdzhc4-linux-6.6.56
  /nix/store/1y6fh888kww9xqgnm6c46dh3n6jnb816-linux-6.6.56-dev
  /nix/store/q6ps95qsbib1rnz9n9d8h9k65kb5khml-pahole-1.27
  /nix/store/sqipvgf0vwdd7ra956rbvv30wh1cnzs3-python3-minimal-3.12.6
  /nix/store/5wvsiqhdwiypi7kgcl3qbs7mz5icphc3-setup-debug-info-dirs-hook
  /nix/store/zmahjcp2d5pddxi53mhk2fx2mjmhxxy7-source
  /nix/store/d9bdvx6sgigmgsydnr7svrh3w9p8yimv-uname
copying path '/nix/store/zmahjcp2d5pddxi53mhk2fx2mjmhxxy7-source' from 'https://cache.nixos.org'...
copying path '/nix/store/5wvsiqhdwiypi7kgcl3qbs7mz5icphc3-setup-debug-info-dirs-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/9dvhqgc1bqsq7xf8x6bhl7gf65zdzhc4-linux-6.6.56' from 'https://cache.nixos.org'...
copying path '/nix/store/qswh3390mf0shsrbq54md3l8w3jxxcfd-getopt-1.1.6' from 'https://cache.nixos.org'...
copying path '/nix/store/q6ps95qsbib1rnz9n9d8h9k65kb5khml-pahole-1.27' from 'https://cache.nixos.org'...
copying path '/nix/store/wxgwfw64c1rmsi8nhdb0dz8s4haycj6b-elfutils-0.191-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/bbcq7nbvp2wqdjm1j2qxqlmpm3maqnx5-libffi-3.4.6' from 'https://cache.nixos.org'...
copying path '/nix/store/d9bdvx6sgigmgsydnr7svrh3w9p8yimv-uname' from 'https://cache.nixos.org'...
copying path '/nix/store/sqipvgf0vwdd7ra956rbvv30wh1cnzs3-python3-minimal-3.12.6' from 'https://cache.nixos.org'...
copying path '/nix/store/5zc6x2aylvgzi32qna61fshgi6abgvmx-elfutils-0.191-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/1y6fh888kww9xqgnm6c46dh3n6jnb816-linux-6.6.56-dev' from 'https://cache.nixos.org'...
building '/nix/store/iy5pvr57bir5dkgiyhfg529w61f6525s-system76-io-module-1.0.4-6.6.56.drv'...
/nix/store/glibjf1bjrqn0gnmv8ypx9y4x627mbh0-system76-io-module-1.0.4-6.6.56
```
