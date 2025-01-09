From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.gevent
Date: Thu, 09 Jan 2025 09:58:33 +0000
Message-ID: <372323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372323
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

- add
```nix
services.homeassistant = {
  enable = true;
  extraPackages = [ caldav ];
};
```
- run `nixos-rebuild switch`

Steps to reproduce the behavior:

1. build *X*

## Build log
```
nix log /nix/store/ns6ihrf5xaj5yp5ny0db09brpi6gbsdb-python3.13-geventhttpclient-2.3.1.drv
https://binarycache.zburbach.eu/zburbach-test/519r7031gxygg2hvw4qg8fil6csrysvh.narinfo
https://binarycache.zburbach.eu/zburbach-test/5lb7nyj57w0qvl2djy67gf41zdmcnywv.narinfo
https://binarycache.zburbach.eu/zburbach-test/bkbyy0366blhqs1mcr3ldwkafqs8i860.narinfo
https://binarycache.zburbach.eu/zburbach-test/14cn1y5z50z8rfg274pxc9njnan5bhhw.narinfo
https://binarycache.zburbach.eu/zburbach-test/1vpajag248r385fc75yy644wiprjmbjp.narinfo
https://binarycache.zburbach.eu/zburbach-test/5hq4nqlzwghcq3cx3f62yrjgvzb7m3gd.narinfo
https://binarycache.zburbach.eu/zburbach-test/4ckgqpr0bifnavr4fsyxmvmjkcidsskr.narinfo
https://binarycache.zburbach.eu/zburbach-test/acxvfb890g9jawlxsj7zs8marxxvzrrs.narinfo
https://binarycache.zburbach.eu/zburbach-test/b6fflj9sw4vdacc3zlwlww33ph5qgkva.narinfo
https://binarycache.zburbach.eu/zburbach-test/b8yqypbs3dcsgjjifrhv9ljwbngcfhys.narinfo
https://binarycache.zburbach.eu/zburbach-test/bnp7hn300fgmh8agvph6akl7sya88qci.narinfo
https://binarycache.zburbach.eu/zburbach-test/9wa0dmjq7hq7hpr0zia5mpv0ndyw2z04.narinfo
https://binarycache.zburbach.eu/zburbach-test/clyaqknn3yfs87spmnim2fvpzfl34rcn.narinfo
https://binarycache.zburbach.eu/zburbach-test/cy5xcifv7x4jnkczqvrcqskr4v8ynl1m.narinfo
https://binarycache.zburbach.eu/zburbach-test/8nnzphdz8z4pxg0jdnald6sz6pw6ddhn.narinfo
https://binarycache.zburbach.eu/zburbach-test/3fqlfqqb53qif2b17005n2qvkjq5d8v8.narinfo
https://binarycache.zburbach.eu/zburbach-test/d0gfdcag8bxzvg7ww4s7px4lf8sxisyx.narinfo
https://binarycache.zburbach.eu/zburbach-test/9cdcy8k4zp8zm03kpqf49xghfk1c451l.narinfo
https://binarycache.zburbach.eu/zburbach-test/ddnmys5wgrifyfimv1qcnga1a5sqlzrm.narinfo
https://binarycache.zburbach.eu/zburbach-test/drmxbq0v8p3dpf3l7sszzal3zdmds33b.narinfo
https://binarycache.zburbach.eu/zburbach-test/gq9pbcplpixh9ddp69kpq5faa0nravs7.narinfo
https://binarycache.zburbach.eu/zburbach-test/hhi8xss4svmiiydklnijdqpv3jjg4l30.narinfo
https://binarycache.zburbach.eu/zburbach-test/izlqy17mqq115hb8i5hdmnmkf537jbaj.narinfo
https://binarycache.zburbach.eu/zburbach-test/5llvp7idhdvcbh90xjy90yg01bh97n04.narinfo
https://binarycache.zburbach.eu/zburbach-test/jsc7rvgynjv335l4gmwsqwvbz5p779s6.narinfo
https://cache.nixos.org/519r7031gxygg2hvw4qg8fil6csrysvh.narinfo
https://cache.nixos.org/5lb7nyj57w0qvl2djy67gf41zdmcnywv.narinfo
https://cache.nixos.org/bkbyy0366blhqs1mcr3ldwkafqs8i860.narinfo
https://cache.nixos.org/14cn1y5z50z8rfg274pxc9njnan5bhhw.narinfo
https://cache.nixos.org/1vpajag248r385fc75yy644wiprjmbjp.narinfo
https://binarycache.zburbach.eu/zburbach-test/kgnmik4l1ypx33qsyw7ayxjnlpd74rq6.narinfo
https://cache.nixos.org/4ckgqpr0bifnavr4fsyxmvmjkcidsskr.narinfo
https://binarycache.zburbach.eu/zburbach-test/ki50qvpcqms8b6yhh806hsq8jwsa1qix.narinfo
https://cache.nixos.org/acxvfb890g9jawlxsj7zs8marxxvzrrs.narinfo
https://cache.nixos.org/b6fflj9sw4vdacc3zlwlww33ph5qgkva.narinfo
https://cache.nixos.org/b8yqypbs3dcsgjjifrhv9ljwbngcfhys.narinfo
https://binarycache.zburbach.eu/zburbach-test/lhdlqmam2spl3y423fsq7pb9p588m5xa.narinfo
https://cache.nixos.org/9wa0dmjq7hq7hpr0zia5mpv0ndyw2z04.narinfo
https://cache.nixos.org/clyaqknn3yfs87spmnim2fvpzfl34rcn.narinfo
https://cache.nixos.org/cy5xcifv7x4jnkczqvrcqskr4v8ynl1m.narinfo
https://binarycache.zburbach.eu/zburbach-test/lkvnjh0h954bihyw804qvx854rb6q9bk.narinfo
https://binarycache.zburbach.eu/zburbach-test/lwbh8gdlskb1gzqkwn82g8fya6cj008l.narinfo
https://cache.nixos.org/gq9pbcplpixh9ddp69kpq5faa0nravs7.narinfo
https://binarycache.zburbach.eu/zburbach-test/nf12vhwd5y3hc28hsvvbk63d420m4q1z.narinfo
https://cache.nixos.org/ddnmys5wgrifyfimv1qcnga1a5sqlzrm.narinfo
https://cache.nixos.org/jsc7rvgynjv335l4gmwsqwvbz5p779s6.narinfo
https://binarycache.zburbach.eu/zburbach-test/pb2di65xkk8kdkv3wmj7p9xyv1ffqw5m.narinfo
https://binarycache.zburbach.eu/zburbach-test/pwg7r7ms3mclyvpyf6dzygc3ibq14hhb.narinfo
https://cache.nixos.org/5llvp7idhdvcbh90xjy90yg01bh97n04.narinfo
https://cache.nixos.org/hhi8xss4svmiiydklnijdqpv3jjg4l30.narinfo
https://cache.nixos.org/kgnmik4l1ypx33qsyw7ayxjnlpd74rq6.narinfo
https://cache.nixos.org/ki50qvpcqms8b6yhh806hsq8jwsa1qix.narinfo
https://cache.nixos.org/lhdlqmam2spl3y423fsq7pb9p588m5xa.narinfo
https://cache.nixos.org/lkvnjh0h954bihyw804qvx854rb6q9bk.narinfo
https://cache.nixos.org/lwbh8gdlskb1gzqkwn82g8fya6cj008l.narinfo
https://cache.nixos.org/nf12vhwd5y3hc28hsvvbk63d420m4q1z.narinfo
https://binarycache.zburbach.eu/zburbach-test/qj9sknibkcml9b4v8gwljh4ph3yg9ssb.narinfo
https://binarycache.zburbach.eu/zburbach-test/rnclwzs5p94hpb3xpy12kpqfd8imn4i3.narinfo
https://binarycache.zburbach.eu/zburbach-test/vamxqxvw5ysfxhfp4pa448rag0vqpqzd.narinfo
https://binarycache.zburbach.eu/zburbach-test/xw316h4kv0hkykqii6xai29xayjg5i0q.narinfo
https://binarycache.zburbach.eu/zburbach-test/sy34hhr390q52k3z9zg8a4sks3893wvx.narinfo
https://binarycache.zburbach.eu/zburbach-test/y9ib4rycanhydllcwq6jb51wsj1idbby.narinfo
https://binarycache.zburbach.eu/zburbach-test/wjpg786zfzf2cf0lxyhfd6rq1m60fla3.narinfo
https://cache.nixos.org/pb2di65xkk8kdkv3wmj7p9xyv1ffqw5m.narinfo
https://cache.nixos.org/pwg7r7ms3mclyvpyf6dzygc3ibq14hhb.narinfo
https://cache.nixos.org/rnclwzs5p94hpb3xpy12kpqfd8imn4i3.narinfo
https://cache.nixos.org/vamxqxvw5ysfxhfp4pa448rag0vqpqzd.narinfo
https://cache.nixos.org/xw316h4kv0hkykqii6xai29xayjg5i0q.narinfo
https://cache.nixos.org/sy34hhr390q52k3z9zg8a4sks3893wvx.narinfo
https://cache.nixos.org/y9ib4rycanhydllcwq6jb51wsj1idbby.narinfo
https://cache.nixos.org/wjpg786zfzf2cf0lxyhfd6rq1m60fla3.narinfo
https://cache.nixos.org/nar/1l1simj4jmsx6qjaf6g3bcl6pi7bfjzx31y42c0pbhk60gzbrvl7.nar.xz
https://cache.nixos.org/nar/0b0dp6i8cw0ar9mx1fp9kj39q1hjlc1s2srrm63bcwxvi21xm39s.nar.xz
https://cache.nixos.org/nar/1m2d9c08g7xm9cdic3mvbfh9p41shncp5bwf595j9snvr1vjifyb.nar.xz
https://cache.nixos.org/nar/1sgbf3in4v2hj5m661b78lbr2zj5zbdj6h3amdgmdsyvxwpikm92.nar.xz
https://cache.nixos.org/nar/1sc03hfyri6bshw3kviczii3xzc8dlx48yhrlg320n7vjrvb4awr.nar.xz
https://cache.nixos.org/nar/058w5clkrmhjxyvg3bzp9kx5b4lxl3swv52qv97rwhs9p0mah4am.nar.xz
https://cache.nixos.org/nar/1ypy6ixzc4wani9gf45647xz9z5d48wdgidmfdr633cygyqw117r.nar.xz
https://cache.nixos.org/nar/1f9ylq30rb1m7k189nhj11k87sakcz863gqllxybvq5dw9wi8rn1.nar.xz
https://cache.nixos.org/nar/06glv8xj83vqw9h4snccgc4sy30g8r0rgg9rwycnx2ifq3irwwxs.nar.xz
https://cache.nixos.org/nar/0kgrjh7jryxv885sxrmmqgxb3mzrsjg1y1l1nz1p1f7yw5z8iy8q.nar.xz
...skipping...
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix {"action":"setPhase","phase":"unpackPhase"}
unpacking source archive /nix/store/ki50qvpcqms8b6yhh806hsq8jwsa1qix-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_useragent.py
Running phase: patchPhase
@nix {"action":"setPhase","phase":"patchPhase"}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {"action":"setPhase","phase":"updateAutotoolsGnuConfigScriptsPhase"}
Running phase: configurePhase
@nix {"action":"setPhase","phase":"configurePhase"}
no configure script, doing nothing
Running phase: buildPhase
@nix {"action":"setPhase","phase":"buildPhase"}
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
warning: no previously-included files matching '__pycache__' found anywhere in distribution
warning: no previously-included files matching '*.py[co]' found anywhere in distribution
* Building wheel...
warning: no previously-included files matching '__pycache__' found anywhere in distribution
warning: no previously-included files matching '*.py[co]' found anywhere in distribution
Successfully built geventhttpclient-2.3.1-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for geventhttpclient-2.3.1-cp313-cp313-linux_x86_64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
Executing pypaInstallPhase
Successfully installed geventhttpclient-2.3.1-cp313-cp313-linux_x86_64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix {"action":"setPhase","phase":"pythonOutputDistPhase"}
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix {"action":"setPhase","phase":"fixupPhase"}
shrinking RPATHs of ELF executables and libraries in /nix/store/9l4yhgxd39qw5zjw2pq04jxnwsck14ki-python3.13-geventhttpclient-2.3.1
shrinking /nix/store/9l4yhgxd39qw5zjw2pq04jxnwsck14ki-python3.13-geventhttpclient-2.3.1/lib/python3.13/site-packages/geventhttpclient/_parser.cpython-313-x86_64-lin>
checking for references to /build/ in /nix/store/9l4yhgxd39qw5zjw2pq04jxnwsck14ki-python3.13-geventhttpclient-2.3.1...
patching script interpreter paths in /nix/store/9l4yhgxd39qw5zjw2pq04jxnwsck14ki-python3.13-geventhttpclient-2.3.1
stripping (with command strip and flags -S -p) in  /nix/store/9l4yhgxd39qw5zjw2pq04jxnwsck14ki-python3.13-geventhttpclient-2.3.1/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/d5mzb2jflv2fak2a5yj0x7hwwd02nxw1-python3.13-geventhttpclient-2.3.1-dist
checking for references to /build/ in /nix/store/d5mzb2jflv2fak2a5yj0x7hwwd02nxw1-python3.13-geventhttpclient-2.3.1-dist...
patching script interpreter paths in /nix/store/d5mzb2jflv2fak2a5yj0x7hwwd02nxw1-python3.13-geventhttpclient-2.3.1-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix {"action":"setPhase","phase":"installCheckPhase"}
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix {"action":"setPhase","phase":"pythonCatchConflictsPhase"}
Running phase: pythonRemoveBinBytecodePhase
@nix {"action":"setPhase","phase":"pythonRemoveBinBytecodePhase"}
Running phase: pythonImportsCheckPhase
@nix {"action":"setPhase","phase":"pythonImportsCheckPhase"}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: geventhttpclient
Running phase: pytestCheckPhase
@nix {"action":"setPhase","phase":"pytestCheckPhase"}
Executing pytestCheckPhase
ImportError while loading conftest '/build/source/tests/conftest.py'.
tests/conftest.py:3: in <module>
    gevent.monkey.patch_all()  # make sure all tests run monkey patched
/nix/store/sy34hhr390q52k3z9zg8a4sks3893wvx-python3.13-gevent-24.2.1/lib/python3.13/site-packages/gevent/monkey.py:1219: in patch_all
    patch_thread(Event=Event, _warnings=_warnings)
/nix/store/sy34hhr390q52k3z9zg8a4sks3893wvx-python3.13-gevent-24.2.1/lib/python3.13/site-packages/gevent/monkey.py:187: in ignores
    return func(*args, **kwargs)
/nix/store/sy34hhr390q52k3z9zg8a4sks3893wvx-python3.13-gevent-24.2.1/lib/python3.13/site-packages/gevent/monkey.py:826: in patch_thread
    main_thread.__real_tstate_lock = main_thread._tstate_lock
```
Build Log

## Additional context

It looks like this error https://github.com/gevent/gevent/issues/2037
Probably updating to a newer version would fix the issue.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250104.8f3e1f8`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/khbvilmsrv4l69nwd52h27j1mp44a0xi-source`

## Notify maintainers

@bjornfor

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/372323
