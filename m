From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcxx-{15,16,etc} segfault when multiple libcxx loaded
Date: Mon, 01 Jan 2024 08:39:39 +0000
Message-ID: <269548.c1873226666@nixpkgs.nixlore.dev>
In-Reply-To: <269548@nixpkgs.nixlore.dev>
References: <269548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269548#issuecomment-1873226666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

patch works on x86-64 11.7.10 on master @ fa094c6dd42f8e62334a146e463e3e4684d405c0.  with no patch, python `import requests` segfaults. when using patch, `import requests` succeeds. 
```console
$ nix-shell -I nixpkgs=./unpatched -p 'python3.withPackages(p: [p.requests])' --run 'python -c "import requests; exit()"'
/private/tmp/nix-shell-50410-0/rc: line 3: 50416 Segmentation fault: 11  python -c "import requests; exit()"
$ nix-shell -I nixpkgs=./patched -p 'python3.withPackages(p: [p.requests])' --run 'python -c "import requests; exit()"'
$
```
test case from the opening comment of bug report also fixed for libcxx-16-0.6 (note libcxx-15.0.7 is not patched)
```console
***** testing dlopen of libcxx ****
dlopen /nix/store/3vgjjc8dhdazx4bxsamr8765ang66nfx-libcxx-6.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/jyqqw1v1nqwwh804cc3piwxafwz28j8k-libcxx-7.1.0/lib/libc++.dylib: succeeded
dlopen /nix/store/cbjzgibqfikbj4s75126ki2rk8fg3pv9-libcxx-8.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/qpi6yv0x5r1wqhwqdzbkrkx7hyq714ia-libcxx-9.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/gkw121rm91qmad6qw05qqlvbxl1r1qy4-libcxx-10.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/j6whmbi6xdr55gxl4s9qqjqi62kvagn6-libcxx-11.1.0/lib/libc++.dylib: succeeded
dlopen /nix/store/xz4bbl2ifh47vmj6wgjfn0gdx5nq409n-libcxx-12.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/vxxkdhhdqm5gk4lpxvkjpqbw28z9fgi5-libcxx-13.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/4kg7hq00vbn9d8qydypi1rwfvj834d0p-libcxx-14.0.6/lib/libc++.dylib: succeeded
/nix/store/yl4b1fqyrp6yv9514q17n7gc0jd39dh6-runtests/bin/runtests: line 3: 94133 Segmentation fault: 11  dltest_$x
dltest_15 failed with 139
dlopen /nix/store/jhzsigl1fnq7bs9xa2yqgydndnbmd1kz-libcxx-16.0.6/lib/libc++.dylib: succeeded
***** testing dlopen of libcxx when linked to executable *****
dlopen /nix/store/3vgjjc8dhdazx4bxsamr8765ang66nfx-libcxx-6.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/jyqqw1v1nqwwh804cc3piwxafwz28j8k-libcxx-7.1.0/lib/libc++.dylib: succeeded
dlopen /nix/store/cbjzgibqfikbj4s75126ki2rk8fg3pv9-libcxx-8.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/qpi6yv0x5r1wqhwqdzbkrkx7hyq714ia-libcxx-9.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/gkw121rm91qmad6qw05qqlvbxl1r1qy4-libcxx-10.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/j6whmbi6xdr55gxl4s9qqjqi62kvagn6-libcxx-11.1.0/lib/libc++.dylib: succeeded
dlopen /nix/store/xz4bbl2ifh47vmj6wgjfn0gdx5nq409n-libcxx-12.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/vxxkdhhdqm5gk4lpxvkjpqbw28z9fgi5-libcxx-13.0.1/lib/libc++.dylib: succeeded
dlopen /nix/store/4kg7hq00vbn9d8qydypi1rwfvj834d0p-libcxx-14.0.6/lib/libc++.dylib: succeeded
dlopen /nix/store/v1cr8zqni615r6fr1j6kgwxrjpmqsm0m-libcxx-15.0.7/lib/libc++.dylib: succeeded
dlopen /nix/store/jhzsigl1fnq7bs9xa2yqgydndnbmd1kz-libcxx-16.0.6/lib/libc++.dylib: succeeded

```
