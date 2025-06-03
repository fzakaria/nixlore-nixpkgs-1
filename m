From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: enable frame pointers by default.
Date: Tue, 03 Jun 2025 07:19:09 +0000
Message-ID: <399014.c2933857698@nixpkgs.nixlore.dev>
In-Reply-To: <399014@nixpkgs.nixlore.dev>
References: <399014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399014#issuecomment-2933857698
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This likely broke native riscv64-linux
```
% nix-build --no-out-link . -A pkgs.hello --eval-system riscv64-linux
<..................>
error: build of '/nix/store/qc1jfcxn5j2jwxw6k2h5iki7xc5b92di-expand-response-params.drv' on 'ssh://builder-vf2' failed: builder for '/nix/store/qc1jfcxn5j2jwxw6k2h5iki7xc5b92di-expand-response-params.drv' failed with exit code 1;
       last 9 log lines:
       > Running phase: unpackPhase
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > gcc: error: unrecognized command-line option '-mno-omit-leaf-frame-pointer'; did you mean '-fno-omit-frame-pointer'?
       > /nix/store/159w6p1ziaa8hpf0p9x9y19dhvp8s873-bootstrap-stage1-stdenv-linux/setup: line 1807: pop_var_context: head of shell_variables not a function context
       > /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh: line 1: pop_var_context: head of shell_variables not a function context
       For full logs, run:
         nix log /nix/store/qc1jfcxn5j2jwxw6k2h5iki7xc5b92di-expand-response-params.drv
<..................>
```
