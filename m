From: "philipp-baumann" <philipp-baumann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] rPackages.arrow: fix for current CRAN version 14.0.0.2
Date: Fri, 23 Feb 2024 20:28:07 +0000
Message-ID: <289274.c1961948349@nixpkgs.nixlore.dev>
In-Reply-To: <289274@nixpkgs.nixlore.dev>
References: <289274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289274#issuecomment-1961948349
X-GitHub-Login: philipp-baumann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
# on darwin-aarch64
nix-build --pure -A rPackages.arrow
```

```sh
* removing '/nix/store/c6azanmwdk0mzx7xh5jsp47lv1mplsvd-r-arrow-14.0.0.2/library/arrow'
error: builder for '/nix/store/rm53v5qzndi2fspvi7i87ah540iq35m1-r-arrow-14.0.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/c++ -std=gnu++17 -I"/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/include" -DNDEBUG -I/nix/store/a5yby7z43cngyy3m3h9hmrbswmpxqflx-arrow-cpp-14.0.0/include   -DARROW_R_WITH_PARQUET -DARROW_R_WITH_DATASET -DARROW_R_WITH_ACERO -DARROW_R_WITH_SUBSTRAIT -DARROW_R_WITH_JSON -DARROW_R_WITH_S3 -I'/nix/store/icgvzqb9iimya88zh611qzbc91b6zxqk-r-cpp11-0.4.7/library/cpp11/include' -isystem /nix/store/ydfb1m5h1lcghpvs2hmv9686z008paij-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c symbols.cpp -o symbols.o
       > /nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/c++ -std=gnu++17 -I"/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/include" -DNDEBUG -I/nix/store/a5yby7z43cngyy3m3h9hmrbswmpxqflx-arrow-cpp-14.0.0/include   -DARROW_R_WITH_PARQUET -DARROW_R_WITH_DATASET -DARROW_R_WITH_ACERO -DARROW_R_WITH_SUBSTRAIT -DARROW_R_WITH_JSON -DARROW_R_WITH_S3 -I'/nix/store/icgvzqb9iimya88zh611qzbc91b6zxqk-r-cpp11-0.4.7/library/cpp11/include' -isystem /nix/store/ydfb1m5h1lcghpvs2hmv9686z008paij-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c table.cpp -o table.o
       > /nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/c++ -std=gnu++17 -I"/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/include" -DNDEBUG -I/nix/store/a5yby7z43cngyy3m3h9hmrbswmpxqflx-arrow-cpp-14.0.0/include   -DARROW_R_WITH_PARQUET -DARROW_R_WITH_DATASET -DARROW_R_WITH_ACERO -DARROW_R_WITH_SUBSTRAIT -DARROW_R_WITH_JSON -DARROW_R_WITH_S3 -I'/nix/store/icgvzqb9iimya88zh611qzbc91b6zxqk-r-cpp11-0.4.7/library/cpp11/include' -isystem /nix/store/ydfb1m5h1lcghpvs2hmv9686z008paij-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c threadpool.cpp -o threadpool.o
       > /nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/c++ -std=gnu++17 -I"/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/include" -DNDEBUG -I/nix/store/a5yby7z43cngyy3m3h9hmrbswmpxqflx-arrow-cpp-14.0.0/include   -DARROW_R_WITH_PARQUET -DARROW_R_WITH_DATASET -DARROW_R_WITH_ACERO -DARROW_R_WITH_SUBSTRAIT -DARROW_R_WITH_JSON -DARROW_R_WITH_S3 -I'/nix/store/icgvzqb9iimya88zh611qzbc91b6zxqk-r-cpp11-0.4.7/library/cpp11/include' -isystem /nix/store/ydfb1m5h1lcghpvs2hmv9686z008paij-libcxx-16.0.6-dev/include/c++/v1    -fPIC  -g -O2  -c type_infer.cpp -o type_infer.o
       > /nix/store/k687y4hiraslz65qz8pli1wb5wmcabvn-clang-wrapper-16.0.6/bin/c++ -std=gnu++17 -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -L/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/lib -L/nix/store/hi4fialjfb9wd2f5al4vpzlyh8dz38fz-libcxx-16.0.6/lib -o arrow.so RTasks.o altrep.o array.o array_to_vector.o arraydata.o arrowExports.o bridge.o buffer.o chunkedarray.o compression.o compute-exec.o compute.o config.o csv.o dataset.o datatype.o expression.o extension-impl.o feather.o field.o filesystem.o io.o json.o memorypool.o message.o parquet.o r_to_arrow.o recordbatch.o recordbatchreader.o recordbatchwriter.o safe-call-into-r-impl.o scalar.o schema.o symbols.o table.o threadpool.o type_infer.o -L/nix/store/a5yby7z43cngyy3m3h9hmrbswmpxqflx-arrow-cpp-14.0.0/lib -larrow_substrait -larrow_dataset -larrow_acero -lparquet -larrow -L/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/lib -lR -lintl -Wl,-framework -Wl,CoreFoundation
       > ld: library not found for -lintl
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       > make: *** [/nix/store/1hfs8ylpsyfrrakhyvskr4dgycd0l16c-R-4.3.2/lib/R/share/make/shlib.mk:10: arrow.so] Error 1
       > ERROR: compilation failed for package 'arrow'
       > * removing '/nix/store/c6azanmwdk0mzx7xh5jsp47lv1mplsvd-r-arrow-14.0.0.2/library/arrow'
       For full logs, run 'nix log /nix/store/rm53v5qzndi2fspvi7i87ah540iq35m1-r-arrow-14.0.0.2.drv'.
```
