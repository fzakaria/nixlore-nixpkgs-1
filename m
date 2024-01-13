From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Switch `umockdev` to `strictDeps = true;`
Date: Sat, 13 Jan 2024 09:39:35 +0000
Message-ID: <280697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/280697
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `umockdev` with `strictDeps` enabled

### Build log
```
Running phase: checkPhase
mesonCheckPhase flags: ''
1/5 umockdev / ioctl-tree                            OK               0.01s
2/5 umockdev:fails-valgrind / umockdev.py            OK               0.03s
3/5 umockdev / static-code                           OK               0.05s
4/5 umockdev:fails-valgrind / umockdev-record        FAIL             0.16s   killed by signal 6 SIGABRT
>>> MALLOC_PERTURB_=14 LD_LIBRARY_PATH=/build/umockdev-0.17.18/build/:/build/umockdev-0.17.18/build PATH=/build/umockdev-0.17.18/build:/nix/store/shy9qq09mnixaaz2crgrxfhjw7142lfg-gobject-introspection-wrapped-1.78.1-dev/bin:/nix/store/xc5casr35bpf24dj0sp3jjwh76mkslg4-glib-2.78.1-dev/bin:/nix/store/f0m95a8gfkwgijbiscbkn7f3ra6ha70x-gettext-0.21.1/bin:/nix/store/7m55djnyz4x0lcffn6c38j57bzpj1a6g-glib-2.78.1-bin/bin:/nix/store/gvlcll7k65ianxjmc0p45dhbh9rvh3ms-gtk-doc-1.33.2/bin:/nix/store/996pampg60i7fzwb6mqjy6kkhky089gd-meson-1.2.3/bin:/nix/store/7p8kahc23klw4lfx1d7i5gs2547mbcj5-ninja-1.11.1/bin:/nix/store/1nvm1a9a9mlwyy7d0hapkzchxgjgpw19-pkg-config-wrapper-0.29.2/bin:/nix/store/c676d8gfhp6vn816v6hyv94f63bpj6yd-vala-0.56.14/bin:/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin:/nix/store/iglj4k87kw89si797gy61nyibv14nh1d-which-2.21/bin:/nix/store/qfmsp1ddy5dx9q4j4iah56lr2drlxyx1-usbutils-017/bin:/nix/store/pyq6gyhgck1nkfyjs6842ysxkxzjxkaj-patchelf-0.15.0/bin:/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin:/nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/bin:/nix/store/bh4lz3c2n3qfbm2hhwjhnqcaxcjs2sm8-glibc-2.38-27-bin/bin:/nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4/bin:/nix/store/lwqnazddv8037sin49482dnzc9iwgg8l-binutils-wrapper-2.40/bin:/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin:/nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4/bin:/nix/store/sq0w0jchkjqbxl47h52kfwa33qp1adfh-findutils-4.9.0/bin:/nix/store/f3g84l92p0njh0gyk1z7cp2k4qnh91ha-diffutils-3.10/bin:/nix/store/7fqp73ncnbwr5bxxszqicf6r33d9yhkw-gnused-4.9/bin:/nix/store/by6918gg7srjyixqk8kbcdlz82d5pcwx-gnugrep-3.11/bin:/nix/store/1713hchhyzawkxfhk9srxklv03bqj55y-gawk-5.2.2/bin:/nix/store/1y7cqy8y76gsx037mhs3cvb33srj4c7g-gnutar-1.35/bin:/nix/store/21drzcpzpi485f9m6ihspg4kayly5425-gzip-1.13/bin:/nix/store/9gdg43h7zrn651lb1ihv2b2qf59im94b-bzip2-1.0.8-bin/bin:/nix/store/452v8bl3sjaq4kil1d9vqxc5vns4cvpp-gnumake-4.4.1/bin:/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin:/nix/store/l6s9gwsallxxgz3qy7xk6410y842m6dn-patch-2.7.6/bin:/nix/store/pp7yamsghaprdxq94vr2iqx1hd5xn2qf-xz-5.4.5-bin/bin:/nix/store/hnz8p5w9xc0ivsiyrgky6f6h7sjb28a5-file-5.45/bin MALLOC_CHECK_=3 G_DEBUG=fatal-warnings,fatal-criticals,gc-friendly TOP_SRCDIR=/build/umockdev-0.17.18 GI_TYPELIB_PATH=/build/umockdev-0.17.18/build:/nix/store/k624agha4kqgfmzba47aad7i3j48k1vl-gobject-introspection-1.78.1/lib/girepository-1.0:/nix/store/1nc5jxs9s71as0pdpnwppflinkbnmij7-umockdev-0.17.18/lib/girepository-1.0 /build/umockdev-0.17.18/src/umockdev-wrapper /build/umockdev-0.17.18/build/test-umockdev-record

5/5 umockdev / umockdev-run                          FAIL             0.24s   killed by signal 6 SIGABRT
>>> LD_LIBRARY_PATH=/build/umockdev-0.17.18/build/:/build/umockdev-0.17.18/build PATH=/build/umockdev-0.17.18/build:/nix/store/shy9qq09mnixaaz2crgrxfhjw7142lfg-gobject-introspection-wrapped-1.78.1-dev/bin:/nix/store/xc5casr35bpf24dj0sp3jjwh76mkslg4-glib-2.78.1-dev/bin:/nix/store/f0m95a8gfkwgijbiscbkn7f3ra6ha70x-gettext-0.21.1/bin:/nix/store/7m55djnyz4x0lcffn6c38j57bzpj1a6g-glib-2.78.1-bin/bin:/nix/store/gvlcll7k65ianxjmc0p45dhbh9rvh3ms-gtk-doc-1.33.2/bin:/nix/store/996pampg60i7fzwb6mqjy6kkhky089gd-meson-1.2.3/bin:/nix/store/7p8kahc23klw4lfx1d7i5gs2547mbcj5-ninja-1.11.1/bin:/nix/store/1nvm1a9a9mlwyy7d0hapkzchxgjgpw19-pkg-config-wrapper-0.29.2/bin:/nix/store/c676d8gfhp6vn816v6hyv94f63bpj6yd-vala-0.56.14/bin:/nix/store/5k91mg4qjylxbfvrv748smfh51ppjq0g-python3-3.11.6/bin:/nix/store/iglj4k87kw89si797gy61nyibv14nh1d-which-2.21/bin:/nix/store/qfmsp1ddy5dx9q4j4iah56lr2drlxyx1-usbutils-017/bin:/nix/store/pyq6gyhgck1nkfyjs6842ysxkxzjxkaj-patchelf-0.15.0/bin:/nix/store/sfgnb6rr428bssyrs54d6d0vv2avi95c-gcc-wrapper-12.3.0/bin:/nix/store/qfqjymymsd2x29yknsgllfiq1h64s3f4-gcc-12.3.0/bin:/nix/store/bh4lz3c2n3qfbm2hhwjhnqcaxcjs2sm8-glibc-2.38-27-bin/bin:/nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4/bin:/nix/store/lwqnazddv8037sin49482dnzc9iwgg8l-binutils-wrapper-2.40/bin:/nix/store/fzlkaj1ax7gl655blfcr6zzvml1vx3bj-binutils-2.40/bin:/nix/store/zx8aqgdy735qzk81glfwil6mbi6ddqb1-coreutils-9.4/bin:/nix/store/sq0w0jchkjqbxl47h52kfwa33qp1adfh-findutils-4.9.0/bin:/nix/store/f3g84l92p0njh0gyk1z7cp2k4qnh91ha-diffutils-3.10/bin:/nix/store/7fqp73ncnbwr5bxxszqicf6r33d9yhkw-gnused-4.9/bin:/nix/store/by6918gg7srjyixqk8kbcdlz82d5pcwx-gnugrep-3.11/bin:/nix/store/1713hchhyzawkxfhk9srxklv03bqj55y-gawk-5.2.2/bin:/nix/store/1y7cqy8y76gsx037mhs3cvb33srj4c7g-gnutar-1.35/bin:/nix/store/21drzcpzpi485f9m6ihspg4kayly5425-gzip-1.13/bin:/nix/store/9gdg43h7zrn651lb1ihv2b2qf59im94b-bzip2-1.0.8-bin/bin:/nix/store/452v8bl3sjaq4kil1d9vqxc5vns4cvpp-gnumake-4.4.1/bin:/nix/store/q8qq40xg2grfh9ry1d9x4g7lq4ra7n81-bash-5.2-p21/bin:/nix/store/l6s9gwsallxxgz3qy7xk6410y842m6dn-patch-2.7.6/bin:/nix/store/pp7yamsghaprdxq94vr2iqx1hd5xn2qf-xz-5.4.5-bin/bin:/nix/store/hnz8p5w9xc0ivsiyrgky6f6h7sjb28a5-file-5.45/bin MALLOC_CHECK_=3 G_DEBUG=fatal-warnings,fatal-criticals,gc-friendly TOP_SRCDIR=/build/umockdev-0.17.18 MALLOC_PERTURB_=68 GI_TYPELIB_PATH=/build/umockdev-0.17.18/build:/nix/store/k624agha4kqgfmzba47aad7i3j48k1vl-gobject-introspection-1.78.1/lib/girepository-1.0:/nix/store/1nc5jxs9s71as0pdpnwppflinkbnmij7-umockdev-0.17.18/lib/girepository-1.0 /build/umockdev-0.17.18/src/umockdev-wrapper /build/umockdev-0.17.18/build/test-umockdev-run
```
### Additional context

### Notify maintainers

@flokli

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/280697
