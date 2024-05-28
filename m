From: "danobi" <danobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: liblldb.so.18.1 shared library dependencies not correctly set
Date: Tue, 28 May 2024 00:20:01 +0000
Message-ID: <315214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315214
X-GitHub-Login: danobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ ldd /nix/store/2033wdzw97yc2j0s51fa1q6max99i6a3-lldb-18.1.5-lib/lib/liblldb.so.18.1 | rg "=>" | awk '{print $3}' | xargs realpath
/usr/lib/libz.so.1.3.1
/nix/store/7hnr99nxrd2aw6lghybqdmkckq60j6l9-python3-3.11.9/lib/libpython3.11.so.1.0
/usr/lib/liblua5.3.so.5.3.6
/usr/lib/libpanelw.so.6.4
/usr/lib/libncursesw.so.6.4
/usr/lib/libformw.so.6.4
/usr/lib/libxml2.so.2.12.6
/usr/lib/libedit.so.0.0.72
/usr/lib/libdl.so.2
/nix/store/92g7nfqk2g4yzy56lfrla3w89i61vnkg-clang-18.1.5-lib/lib/libclang-cpp.so.18.1
/nix/store/xpw2cabpd7vg67gakv727rz0gz9k84dy-llvm-18.1.5-lib/lib/libLLVM.so.18.1
/usr/lib/libstdc++.so.6.0.32
/usr/lib/libm.so.6
/usr/lib/libgcc_s.so.1
/usr/lib/libc.so.6
/usr/lib/liblzma.so.5.6.1
/usr/lib/libicuuc.so.74.2
/nix/store/kbg5m7fyi1w23fyfmxjhhzcbd577rpg0-libffi-3.4.6/lib/libffi.so.8.1.4
/nix/store/k7zgvzp2r31zkg9xqgjim7mbknryv6bs-glibc-2.39-52/lib/librt.so.1
/usr/lib/libicudata.so.74.2
```
I expect that these dependencies should resolve to /nix/store/ and not to /usr/lib/.

### Steps To Reproduce

FWIW, I am working on adding LLVM 18 support to bpftrace CI. (We are loving nix's role in our CI, btw).

I'm not sure if enough information is contained in the store path I shared above. But if not, I have a reproducer here: https://github.com/danobi/bpftrace/tree/nix_llvm18-nixpkgs . Just run `nix build`. You should see the following failure:
```
$ git rev-parse HEAD
4e8414c021d9d4ebd1c19106b87ab069b56a9742
$ nix build
$ ./result/bin/bpftrace
./result/bin/bpftrace: error while loading shared libraries: libicuuc.so.74: cannot open shared object file: No such file or directory
```
I discovered lldb is related through LD_DEBUG=all:
```
$ LD_DEBUG=all ./result/bin/bpftrace
[..]
   2726159:     file=libicuuc.so.74 [0];  needed by /nix/store/hcag2qn4njvps4wpy7fnjb20y80fynni-lldb-18.1.5-lib/lib/../../../../lib/libxml2.so.2 [0]
   2726159:     find library=libicuuc.so.74 [0]; searching
[..]
```
### Expected behavior
lldb.so dynamic dependencies to resolve into nix store.

### Notify maintainers

(apologies if I got the list wrong)

@dtzWill
@ericson2314
@lovek323
@qyliss
@RossComputerGuy
@rrbutani
@sternenseemann

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.7-arch1-2, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/home/dxu/.nix-defexpr/channels/nixpkgs`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315214
