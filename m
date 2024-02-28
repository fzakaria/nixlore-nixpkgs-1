From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] rPackages.arrow: fix build v14.0.0.2
Date: Wed, 28 Feb 2024 23:39:30 +0000
Message-ID: <292149.c1970099233@nixpkgs.nixlore.dev>
In-Reply-To: <292149@nixpkgs.nixlore.dev>
References: <292149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292149#issuecomment-1970099233
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `rPackages.arrow` Compiles and is functional on `linux-x86_64`:

```r
> arrow::arrow_info()       
Arrow package version: 14.0.0.2

Capabilities:
               
acero      TRUE
dataset    TRUE
substrait  TRUE
parquet    TRUE
json       TRUE
s3         TRUE
gcs        TRUE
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
jemalloc   TRUE
mimalloc   TRUE

Memory:
                  
Allocator jemalloc
Current    0 bytes
Max        0 bytes

Runtime:
                          
SIMD Level          avx512
Detected SIMD Level avx512

Build:
                           
C++ Library Version  14.0.0
C++ Compiler            GNU
C++ Compiler Version 13.2.0

> sessionInfo() 
timedatectl: /lib64/libc.so.6: version `GLIBC_2.35' not found (required by /nix/store/dkw193dr7fy5z05y6qllpigjfcr460v6-gfortran-13.2.0-lib/lib/libgcc_s.so.1)
timedatectl: /lib64/libc.so.6: version `GLIBC_2.34' not found (required by /nix/store/dkw193dr7fy5z05y6qllpigjfcr460v6-gfortran-13.2.0-lib/lib/libgcc_s.so.1)
R version 4.3.2 (2023-10-31)
Platform: x86_64-pc-linux-gnu (64-bit)
Running under: Rocky Linux 8.7 (Green Obsidian)

Matrix products: default
BLAS/LAPACK: /nix/store/syr47j2liwflcp68q32l4r87cv4gi7yp-blas-3/lib/libblas.so.3;  LAPACK version 3.12.0

locale:
[1] C

time zone: Europe/Zurich
tzcode source: system (glibc)

attached base packages:
[1] stats     graphics  grDevices utils     datasets  methods   base     

loaded via a namespace (and not attached):
 [1] tidyselect_1.2.0 bit_4.0.5        compiler_4.3.2   magrittr_2.0.3  
 [5] assertthat_0.2.1 R6_2.5.1         cli_3.6.2        glue_1.6.2      
 [9] bit64_4.0.5      vctrs_0.6.5      lifecycle_1.0.4  arrow_14.0.0.2  
[13] rlang_1.1.2      purrr_1.0.2     
Warning message:
In system("timedatectl", intern = TRUE) :
  running command 'timedatectl' had status 1 and error message 'Function not implemented'
```

- `rPackages.arrow` Compiles and is functional on `darwin-aarch64`:

```r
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

> sessionInfo()
R version 4.3.2 (2023-10-31)
Platform: aarch64-apple-darwin23.3.0 (64-bit)
Running under: macOS Sonoma 14.2.1

Matrix products: default
BLAS:   /nix/store/yr2iy5lgskn97n7dval3q1f0svn8vjxy-blas-3/lib/libblas.dylib 
LAPACK: /nix/store/hngg0chmy7jkhncdx57js5v9vx2ppby0-openblas-0.3.26/lib/libopenblasp-r0.3.26.dylib;  LAPACK version 3.12.0

locale:
[1] C/UTF-8/C/C/C/C

time zone: Europe/Zurich
tzcode source: internal

attached base packages:
[1] stats     graphics  grDevices utils     datasets  methods   base     

other attached packages:
[1] arrow_14.0.0.2

loaded via a namespace (and not attached):
 [1] tidyselect_1.2.0 bit_4.0.5        compiler_4.3.2   magrittr_2.0.3  
 [5] assertthat_0.2.1 R6_2.5.1         cli_3.6.2        glue_1.6.2      
 [9] bit64_4.0.5      vctrs_0.6.5      lifecycle_1.0.4  rlang_1.1.2     
[13] purrr_1.0.2
```
