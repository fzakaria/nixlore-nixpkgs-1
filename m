From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sun, 07 Apr 2024 11:34:37 +0000
Message-ID: <294933.c2041439075@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041439075
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add `name = "r-arrow-${pkgs.arrow-cpp.version}"` into the overrides to update the path name too.

thanks :-)

```r
> arrow::arrow_info()
Arrow package version: 15.0.0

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
                           
C++ Library Version  15.0.0
C++ Compiler          Clang
C++ Compiler Version 16.0.6
```

The main reason this is easier is the time it needs for merging PRs, when arrow-cpp increases in major release on Nixpkgs. Since this now works i agree its a preferable solution. It looks not much happened at v15 on CRAN except probably fixing build stuff for cran comments. https://github.com/apache/arrow/blob/main/r/NEWS.md https://cran.r-project.org/web/packages/arrow/news/news.html https://cran.r-project.org/web/packages/arrow/news/news.html
