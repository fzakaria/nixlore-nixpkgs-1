From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lean4: `lake build` does not complete successfully by default
Date: Wed, 21 May 2025 17:39:35 +0000
Message-ID: <409490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409490
X-GitHub-Login: warmdarksea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

`lake build` on the default `lake init` "hello, world" project fails by default but succeeds when LEAN_CC=clang.

### Steps to reproduce

Here is the failing command (it also gives a git error on pure shell? unclear why):

```
[clownpiece@hell:/tmp/tmp.PIydzbB81E]$ nix-shell --pure -p lean4

[nix-shell:/tmp/tmp.PIydzbB81E]$ lake init
error: external command 'git' exited with code 255
warning: failed to initialize git repository

[nix-shell:/tmp/tmp.PIydzbB81E]$ lake build
info: tmp-PIydzbB81E: no previous manifest, creating one from scratch
info: toolchain not updated; already up-to-date
✖ [8/8] Building «tmp-piydzbb81e»
trace: .> gcc -o ././.lake/build/bin/tmp-piydzbb81e ././.lake/build/ir/Main.c.o.export ././.lake/build/ir/Tmp/PIydzbB81E/Basic.c.o.export ././.lake/build/ir/Tmp/PIydzbB81E.c.o.export -L /nix/store/hm1l63wb1fz28d8kryvl3c36sl5wbs0h-lean4-4.18.0/lib/lean -Wl,--start-group -lleancpp -lLean -Wl,--end-group -lStd -Wl,--start-group -lInit -lleanrt -Wl,--end-group -lstdc++ -lLake  /nix/store/c0q4z4lnfdb5adqcm7xdivsrbmvw065h-gmp-with-cxx-6.3.0/lib/libgmp.so -L/nix/store/vfw8hhr46ih7gj2gfzh3m977cz0zbchs-libuv-1.50.0/lib -luv -lm -ldl -pthread
info: stderr:
/nix/store/hzw38c3f7s0w200cgk9645z53al7k8lw-binutils-2.44/bin/ld: cannot find : No such file or directory
collect2: error: ld returned 1 exit status
error: external command 'gcc' exited with code 1
Some required builds logged failures:
- «tmp-piydzbb81e»
error: build failed
```

Here it is working with clang:

```
[clownpiece@hell:/tmp/tmp.PIydzbB81E]$ nix-shell --pure -p lean4 -p llvmPackages_19.clang

[nix-shell:/tmp/tmp.PIydzbB81E]$ lake init
error: external command 'git' exited with code 255
warning: failed to initialize git repository

[nix-shell:/tmp/tmp.PIydzbB81E]$ LEAN_CC=clang lake build
info: tmp-PIydzbB81E: no previous manifest, creating one from scratch
info: toolchain not updated; already up-to-date
Build completed successfully.

[nix-shell:/tmp/tmp.PIydzbB81E]$ ./.lake/build/bin/tmp-piydzbb81e 
Hello, world!
```

### Expected behaviour

`lake build` should work without requiring workarounds.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

`
[clownpiece@hell:/tmp/tmp.PIydzbB81E]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.5, NixOS, 25.05 (Warbler), 25.05.20250504.979daf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `""`
 - nixpkgs: `/nix/store/708n1gvb7yizlay48z15cx51ciicvv2a-source`
`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/409490
