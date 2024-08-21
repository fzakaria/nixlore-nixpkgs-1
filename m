From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `swiProlog` with lsp in `extraPacks` no longer builds
Date: Wed, 21 Aug 2024 13:35:25 +0000
Message-ID: <336326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336326
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
It seems that `swiProlog` errors with `Could not find executable file "git" in $PATH` when attempting to have [jamesnvc/lsp_server](https://github.com/NixOS/nixpkgs/issues/195383) in `extraPacks`. There has been no updates in the lsp_server. I came across this while trying to update my systems. Currently, `swipl --version` says `SWI-Prolog version 9.1.21 for x86_64-linux`, so that was the last build I had with the lsp not causing a build failure.

### Steps To Reproduce

Steps to reproduce the behavior:
1. build this expression:

```nix
( 
  # HEAD as of writing this GH Issue.
  with (import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/8cdbfd38e917317cb07e760c8efaf2d0db04b705.tar.gz) {}); let
    prolog-language-server = fetchFromGitHub {
      owner = "jamesnvc";
      repo = "lsp_server";
      rev = "v2.2.11";
      hash = "sha256-6MYFulJsTTAKVtsFwLJy7Rn1d9ZlrD+EwpH93BA/GgQ=";
    };
  in
  swiProlog.override {
    extraPacks = [ "'file://${prolog-language-server}'" ];
  }
)
```

### Build log

```
error: builder for '/nix/store/42b4knlisal6g26p5ywv30i17qgp85gd-swi-prolog-9.2.6.drv' failed with exit code 2;
       last 10 log lines:
       > [38/40] Build home/library/ext/tipc/tipc/INDEX.pl
       > [39/40] Build home/library/ext/ssl/INDEX.pl
       > [39/40] Install the project...
       > -- Install configuration: "Release"
       > -- Set non-toolchain portion of runtime path of "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/bin/x86_64-linux/swipl" to "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/lib/x86_64-linux"
       > -- Set non-toolchain portion of runtime path of "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/libswipl.so.9.2.6" to "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/lib/x86_64-linux"
       > -- Set non-toolchain portion of runtime path of "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/bin/x86_64-linux/swipl-ld" to "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/lib/x86_64-linux"
       > -- Set non-toolchain portion of runtime path of "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/lib/x86_64-linux/libjpl.so" to "/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/lib/x86_64-linux:/nix/store/wriyrcklxnxbfr7f4ymirscmrh96kh88-openjdk-21.0.3+9/include:/nix/store/wriyrcklxnxbfr7f4ymirscmrh96kh88-openjdk-21.0.3+9/lib/openjdk/lib/server"
       > /homeless-shelter: No such file or directory
       > ERROR: -g pack_install('file:///nix/store/6l17gg2g0q8cjsbhlxa39c9mxw5zp6fx-source', [package_directory("/nix/store/ymi7vc46jxxwvrxbc0nxk77jkp0q8ksc-swi-prolog-9.2.6/lib/swipl/extra-pack"), silent(true), interactive(false)]).: Could not find executable file "git" in $PATH
       For full logs, run 'nix log /nix/store/42b4knlisal6g26p5ywv30i17qgp85gd-swi-prolog-9.2.6.drv'.
```

### Additional Context

It seems this started happening in [9.2.5](https://github.com/matko/nixpkgs/commit/f3851cb7814fd0429613f7640810b822bda4467d). Works fine on the parent commit.

### Notify maintainers

@meditans @matko

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.8, NixOS, 24.11 (Vicuna), 24.11.20240709.feb2849`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - channels(root): `""`
 - channels(mathiassven): `"home-manager"`
 - nixpkgs: `/nix/store/xr9wjzx0cdnwkmhzz74h8lphgn5jmyv3-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/336326
