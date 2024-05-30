From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb.so.18.1 shared library dependencies not correctly set
Date: Thu, 30 May 2024 23:08:38 +0000
Message-ID: <315214.c2140984583@nixpkgs.nixlore.dev>
In-Reply-To: <315214@nixpkgs.nixlore.dev>
References: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214#issuecomment-2140984583
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Here's the root cause: https://github.com/llvm/llvm-project/blob/d4ff9615a1531f4a466b7d1fb0f175e3ae489289/lldb/source/API/CMakeLists.txt#L147-L153
> 
> Sweet, I'll get started on a PR fixing this. If you can find any other affected versions, lmk.

looks like it is an issue all the way back to llvm12.

```console
$ nix-build -A llvmPackages_12.lldb.lib
/nix/store/bls4l47mjga4s869vvqppkh6s1n27fhr-lldb-12.0.1-lib
$ patchelf --print-rpath result-lib/lib/liblldb.so|xargs -d ':' -n 1
$ORIGIN/..//nix/store/bls4l47mjga4s869vvqppkh6s1n27fhr-lldb-12.0.1-lib/lib
///nix/store/wn3s8rxc7zv00ibj9gsj8f353yj4849s-llvm-12.0.1-lib/lib
$ORIGIN/../../../../lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib
/nix/store/qhfk7hvngljfi8bck3b7rskl69h5xk8g-clang-12.0.1-lib/lib
```
