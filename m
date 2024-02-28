From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages.arrow: fix for current CRAN version 14.0.0.2
Date: Wed, 28 Feb 2024 15:53:07 +0000
Message-ID: <289274.c1969283679@nixpkgs.nixlore.dev>
In-Reply-To: <289274@nixpkgs.nixlore.dev>
References: <289274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289274#issuecomment-1969283679
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested on linux-aarch64 (rpi5), compiles and runs:
> 
> ```
> > arrow::arrow_info()
> Arrow package version: 14.0.0.2
> 
> Capabilities:
>                
> acero      TRUE
> dataset    TRUE
> substrait  TRUE
> parquet    TRUE
> json       TRUE
> s3         TRUE
> gcs        TRUE
> utf8proc   TRUE
> re2        TRUE
> snappy     TRUE
> gzip       TRUE
> brotli     TRUE
> zstd       TRUE
> lz4        TRUE
> lz4_frame  TRUE
> lzo       FALSE
> bz2        TRUE
> jemalloc   TRUE
> mimalloc   TRUE
> 
> Memory:
>                   
> Allocator jemalloc
> Current    0 bytes
> Max        0 bytes
> 
> Runtime:
>                         
> SIMD Level          none
> Detected SIMD Level none
> 
> Build:
>                            
> C++ Library Version  14.0.0
> C++ Compiler            GNU
> C++ Compiler Version 13.2.0
> ```
> 
> I like the approach you're going for, this way, the package and the cpp lib will never desync again. I was just wondering, do we need to all these changes in the `pkgs/development/r-modules/cran-packages.nix` file? That's really a lot.

thanks for testing. actually, valid point it's all the CRAN package updates, which is better handled by an upgrade process. However, since one does already the effort of fixing packages, wouldn't it make sense to allow for single package updates at https://github.com/NixOS/nixpkgs/blob/nixos-23.11/pkgs/development/r-modules/generate-r-packages.R as an extension? For this PR, will get back to current master list of CRAN pkgs, and only update arrow.
