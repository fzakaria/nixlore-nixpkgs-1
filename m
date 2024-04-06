From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sat, 06 Apr 2024 08:22:36 +0000
Message-ID: <294933.c2041014958@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041014958
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, rPackages.arrow v15 has been released, right? Maybe we can first test for version equality. If it's a match, use pkgs.arrow-cpp, otherwise the overridden one.
> 

its still v14 for rPackages.arrow, so i'd suggest to also bump that in this PR to make it efficient and get v15 directly. Before, to show that it still works with the conditional override (arrow-cpp in nixpkgs is already at v15, hence the download and build of custom arrow-cpp v14.0.0 input version is triggered for rPackages.arrow (14.0.0.2).

```sh
 nix-shell -I nixpkgs=. -p rPackages.arrow R

[nix-shell:~/git/nixpkgs]$ R

R version 4.3.2 (2023-10-31) -- "Eye Holes"
Copyright (C) 2023 The R Foundation for Statistical Computing
Platform: aarch64-apple-darwin23.3.0 (64-bit)

R is free software and comes with ABSOLUTELY NO WARRANTY.
You are welcome to redistribute it under certain conditions.
Type 'license()' or 'licence()' for distribution details.

  Natural language support but running in an English locale

R is a collaborative project with many contributors.
Type 'contributors()' for more information and
'citation()' on how to cite R or R packages in publications.

Type 'demo()' for some demos, 'help()' for on-line help, or
'help.start()' for an HTML browser interface to help.
Type 'q()' to quit R.

[Previously saved workspace restored]

> .libPaths(.libPaths()[-1])
> arrow::arrow_info()
Arrow package version: 14.0.0.2

Capabilities:
               
acero      TRUE
dataset    TRUE
substrait  TRUE
parquet    TRUE
json       TRUE
s3         TRUE
gcs       FALSE
utf8proc   TRUE
re2        TRUE
snappy     TRUE
gzip       TRUE
brotli     TRUE
zstd       TRUE
lz4        TRUE
lz4_frame  TRUE
lzo       FALSE
bz2        TRUE
jemalloc  FALSE
mimalloc   TRUE

Memory:
                  
Allocator mimalloc
Current    0 bytes
Max        0 bytes

Runtime:
                        
SIMD Level          none
Detected SIMD Level none

Build:
                           
C++ Library Version  14.0.0
C++ Compiler          Clang
C++ Compiler Version 16.0.6
```
