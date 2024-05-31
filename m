From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_{12,13,14,15,16,17,18,git}.lldb: add patch to remove origin variable
Date: Fri, 31 May 2024 04:29:13 +0000
Message-ID: <316045.c2141213043@nixpkgs.nixlore.dev>
In-Reply-To: <316045@nixpkgs.nixlore.dev>
References: <316045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316045#issuecomment-2141213043
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rpaths for LLVM12-18. looks like LLVM13 is still using `$ORIGIN/../../../../lib` for some reason.

patchelf --print-rpath $x|xargs -d : -n 1
```console
$ORIGIN/..//nix/store/cxdbc9gkk08flmgvy070qdmnq0zppkij-lldb-12.0.1-lib/lib
///nix/store/wn3s8rxc7zv00ibj9gsj8f353yj4849s-llvm-12.0.1-lib/lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib
/nix/store/qhfk7hvngljfi8bck3b7rskl69h5xk8g-clang-12.0.1-lib/lib

$ORIGIN/..//nix/store/aici40kvdhlb4pmz2hrv2w60aclnc73k-lldb-13.0.1-lib/lib
///nix/store/lz8sjwcrfrk1jqmsrdm6ikrra5824y8z-llvm-13.0.1-lib/lib
$ORIGIN/../../../../lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/d4dzkmwkyrkc1l8z9x7vcdj193fx4g45-gcc-12.3.0-lib/lib
/nix/store/fvgyp8fqjkxif8gbab23h6dvgqi55sd8-clang-13.0.1-lib/lib

$ORIGIN/..//nix/store/wfr0lw9g3dragcyg8rnv1i064ncvwj93-lldb-14.0.6-lib/lib
/nix/store/lh3dq18c0a6d8nybvm9z68fr04vlq8w1-llvm-14.0.6-lib/lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib
/nix/store/js44niygpsvdni002pjk7jx1yx4gr822-clang-14.0.6-lib/lib

$ORIGIN/..//nix/store/q8ypj9ymv55nv551nvhf7pirs9nw4yga-lldb-15.0.7-lib/lib
/nix/store/33drjrjajqv0xd7jg5hiq47pdwd641gh-llvm-15.0.7-lib/lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib
/nix/store/k8m2f5rwb4ryx20cm1mjy1gmrfjbksc1-clang-15.0.7-lib/lib

$ORIGIN/..//nix/store/0jcgihrrjxhdy9lw2mgpyq3lazy3ja2s-lldb-16.0.6-lib/lib
/nix/store/gshzcbn5677fyp2g46wx49r7jdzsa05h-llvm-16.0.6-lib/lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/px860gmf08bwx7cwdnilzscgp3540j8p-clang-16.0.6-lib/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib

$ORIGIN/..//nix/store/cxzf6ryar2ldvdvm9ly33fifcmf05hmg-lldb-17.0.6-lib/lib
/nix/store/ax9wbqknwawnl21kvkp8l6jn2r6q0l90-llvm-17.0.6-lib/lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/wxxgsgjxbnkkyczgf8lkbfrsqiywm8bi-clang-17.0.6-lib/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib

/nix/store/yvk6901c28z1vpshzvp0z4qyxi274jlh-llvm-18.1.6-lib/lib
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib
/nix/store/x5mpg1pjazhvja8aq0yxig2zgz51i9c1-lua-5.3.6/lib
/nix/store/j4m3lwhh4x0bzilvi77d512ahry775nq-ncurses-6.4/lib
/nix/store/lv6nackqis28gg7l2ic43f6nk52hb39g-zlib-1.3.1/lib
/nix/store/bmjckrv5ryxahvkldr47jyx7zmlrcan3-libedit-20230828-3.1/lib
/nix/store/kf7fzax0av9him9m4zcmbqmihh5108wq-libxml2-2.12.7/lib
/nix/store/5d52f93rlhp8xbjc94kycxfs70dbwna6-clang-18.1.6-lib/lib
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib
/nix/store/xvzz97yk73hw03v5dhhz3j47ggwf1yq1-gcc-13.2.0-lib/lib
```
the other uses of `$ORIGIN` could be removed but that seems like a separate issue and are not really a problem since there is only one `../` level so it isn't exiting the deviation
