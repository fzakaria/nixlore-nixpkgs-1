From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hnterm: init at 0.4
Date: Tue, 15 Oct 2024 20:49:15 +0000
Message-ID: <345976.c2415075266@nixpkgs.nixlore.dev>
In-Reply-To: <345976@nixpkgs.nixlore.dev>
References: <345976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345976#issuecomment-2415075266
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build is failing in x86_64-linux
```
❯ nix build github:Br1ght0ne/nixpkgs/hnterm-0.4#hnterm
error: builder for '/nix/store/gwgwqngad07pfpkq5xfsyshap0pxgz4p-hnterm-0.4.drv' failed with exit code 2;
       last 10 log lines:
       > /build/source/src/impl-ncurses.cpp:194:21: warning: comparison of integer expressions of different signedness: 'int' and 'std::array<Data, 5>::size_type' {aka 'long unsigned int'} [-Wsign-compare]
       >   194 |             if (idx == g_fetchData.size()) break;
       >       |                 ~~~~^~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/impl-ncurses.cpp:196:17: warning: comparison of integer expressions of different signedness: 'int' and 'std::array<Data, 5>::size_type' {aka 'long unsigned int'} [-Wsign-compare]
       >   196 |         if (idx == g_fetchData.size()) break;
       >       |             ~~~~^~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [src/CMakeFiles/hnterm.dir/build.make:90: src/CMakeFiles/hnterm.dir/hn-state.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:247: src/CMakeFiles/hnterm.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/gwgwqngad07pfpkq5xfsyshap0pxgz4p-hnterm-0.4.drv'.
```
