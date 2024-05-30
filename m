From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: liblldb.so.18.1 shared library dependencies not correctly set
Date: Thu, 30 May 2024 22:59:01 +0000
Message-ID: <315214.c2140976839@nixpkgs.nixlore.dev>
In-Reply-To: <315214@nixpkgs.nixlore.dev>
References: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214#issuecomment-2140976839
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Debugged a little further. Seems like RPATH is not correctly set:
> 
> ```
> $ readelf -d /nix/store/2033wdzw97yc2j0s51fa1q6max99i6a3-lldb-18.1.5-lib/lib/liblldb.so.18.1 | rg runpath
>  0x000000000000001d (RUNPATH)            Library runpath: [/nix/store/xpw2cabpd7vg67gakv727rz0gz9k84dy-llvm-18.1.5-lib/lib:$ORIGIN/../../../../lib:/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib:/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib:/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib:/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib:/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib:/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib:/nix/store/92g7nfqk2g4yzy56lfrla3w89i61vnkg-clang-18.1.5-lib/lib:/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib:/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib]
> ```
> 
> Note how `$ORIGIN/../../../../lib` is the second entry. This is probably what's triggering the resolution into the host.

oof -- that's pretty bad. it is adding /lib to the RPATH!!!!
