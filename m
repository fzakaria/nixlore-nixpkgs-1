From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] adaptivecpp: init at 24.06.0
Date: Sun, 08 Dec 2024 04:15:39 +0000
Message-ID: <360893.c2525410438@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893#issuecomment-2525410438
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the output more closely, I'm not convinced the executables *should* be wrapped. I've built it without any wrapping, and `/nix/store/HASH-adaptivecpp-24.06.0/etc/AdaptiveCpp/acpp-rocm.json` contains all the paths, which should be used as the default arguments. (Also note, acpp, syclcc and syclcc-clang all seem to be the same file, the code just branches depending on the filename)

I got different results for the tests though (both with and without wrapping):
`cmake .. -DAdaptiveCpp_DIR=/nix/store/HASH-adaptivecpp-24.06.0/lib/cmake/AdaptiveCpp -DBOOST_ROOT=/nix/store/HASH-boost-1.81.0-dev/lib/cmake/ -DACPP_TARGETS=generic` compiles and `sycl_tests` runs fine, just like without `ACPP_TARGETS`.
However none of them run on my GPU (RX 6800), I get:
`Default-selected queue runs on device: hipSYCL OpenMP host device`
