From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.arrow: workaround to reduce future`arrow-cpp` mismatches and fix build for `darwin`
Date: Sun, 07 Apr 2024 11:15:54 +0000
Message-ID: <294933.c2041433872@nixpkgs.nixlore.dev>
In-Reply-To: <294933@nixpkgs.nixlore.dev>
References: <294933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294933#issuecomment-2041433872
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We'll have a mismatch in the versions. It reports 15.0.1 (CRAN from cran-packages.nix )in the nix path but it uses the 15.0.0 for the source.
> 
> ```r
> > .libPaths()
>  [1] "/Users/philipp/Library/R/arm64/4.3/library"                                               
>  [2] "/nix/store/zkvd1icg3k4smsajc4m4bsfmgx67c68j-r-arrow-15.0.1/library"                       
>  [3] "/nix/store/hnr0v66cah81941bxzn1g3q90dn8phfk-r-assertthat-0.2.1/library"                   
>  [4] "/nix/store/1083x08shvisrak9sg28k6ga1121fw9a-r-bit64-4.0.5/library"                        
>  [5] "/nix/store/c352djcc65lgv8ym9w349nd5kb91fy5y-r-bit-4.0.5/library"                          
>  [6] "/nix/store/9yjksf1l03iwigyhyhf4x4lxammfb77n-r-cpp11-0.4.7/library"                        
>  [7] "/nix/store/krnp8xvda19g32h9zc58516a049dd00n-r-glue-1.7.0/library"                         
>  [8] "/nix/store/ywq4nq7h4is4y1sf17ah78bfxyfppwvf-r-purrr-1.0.2/library"                        
>  [9] "/nix/store/0khkc353iqsga6capbngcydbdb68z8bg-r-cli-3.6.2/library"                          
> [10] "/nix/store/3pr8ia83blvb4i9w14ghdfgh7hfds1dc-r-lifecycle-1.0.4/library"                    
> [11] "/nix/store/2vikwgfmmp5sqiw92zizcn6pfacnqp8z-r-rlang-1.1.3/library"                        
> [12] "/nix/store/vd5qg62gagixxk7mf0xz2fy16gbbf6lp-r-magrittr-2.0.3/library"                     
> [13] "/nix/store/vzkix10k1l19vfk8h7xfl0ajax9l2v1x-r-vctrs-0.6.5/library"                        
> [14] "/nix/store/alkqhfhd0a2cx1m73zj9i43h6ab5pig5-r-R6-2.5.1/library"                           
> [15] "/nix/store/q136l6pybrivh94xxvd0z7b9kj6azny3-r-tidyselect-1.2.1/library"                   
> [16] "/nix/store/svazjq003nxhhxsbajcf4az2hxpl4x72-r-withr-3.0.0/library"                        
> [17] "/nix/store/5wgl1kh8klm45pv4g55k5fw9ffdyz070-apple-framework-CoreFoundation-11.0.0/Library"
> [18] "/nix/store/7dhbarll7piq26cx0pcig5sk9cd9df21-R-4.3.3/lib/R/library"                        
> > .libPaths(.libPaths()[-1])
> > arrow::arrow_info()
> Arrow package version: 15.0.0
> 
> Capabilities:
>                
> acero      TRUE
> dataset    TRUE
> substrait  TRUE
> parquet    TRUE
> json       TRUE
> s3         TRUE
> gcs       FALSE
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
> jemalloc  FALSE
> mimalloc   TRUE
> 
> Memory:
>                   
> Allocator mimalloc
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
> C++ Library Version  15.0.0
> C++ Compiler          Clang
> C++ Compiler Version 16.0.6
> ```

@jbedo does it justify an extension of the update process/script? because we would then need to have a specific list of packages from CRAN but with specific source handling.
