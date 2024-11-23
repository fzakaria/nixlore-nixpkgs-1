From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sat, 23 Nov 2024 06:38:15 +0000
Message-ID: <357113.c2495368240@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495368240
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An alternative approach would be to make multiple outputs:
```diff
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -22,6 +22,11 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-xy/fgy3+YvSdfq5ngPVbAmRpYyJH27Cft5QxBwFQumU=";
   };

+  outputs = [
+    "bin"
+    "out"
+  ];
+
   cargoDeps = rustPlatform.importCargoLock {
     lockFile = ./Cargo.lock;
     outputHashes = {
@@ -48,11 +53,15 @@ python3Packages.buildPythonApplication rec {
   ];

   postInstall = ''
+    mkdir -p $bin/bin
+    mv $out/bin/uv $out/bin/uvx $bin/bin/
+    rmdir $out/bin
+
     export HOME=$TMPDIR
     installShellCompletion --cmd uv \
-      --bash <($out/bin/uv --generate-shell-completion bash) \
-      --fish <($out/bin/uv --generate-shell-completion fish) \
-      --zsh <($out/bin/uv --generate-shell-completion zsh)
+      --bash <($bin/bin/uv --generate-shell-completion bash) \
+      --fish <($bin/bin/uv --generate-shell-completion fish) \
+      --zsh <($bin/bin/uv --generate-shell-completion zsh)
   '';

   pythonImportsCheck = [ "uv" ];
```
You don't get the `PYTHON_PATH` propagation this way nor any python binary in the `PATH`:
```nix
with import <nixpkgs> {};

mkShell {
    buildInputs = [ ruff.bin uv.bin ];
}
```
Their dependency tree:
```
/nix/store/85z1nbxvjlysgpf7xsix8zxccb3qhpiv-uv-0.4.30-bin
├───/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36
│   ├───/nix/store/2d5spnl8j5r4n1s4bj1zmra7mwx0f1n8-xgcc-13.3.0-libgcc
│   ├───/nix/store/qwjjm4j652ck9izaid7bz63s4hd5bnha-libidn2-2.3.7
│   │   ├───/nix/store/6pqgj71r0850b0cd95yxx0d52zax016i-libunistring-1.2
│   │   │   └───/nix/store/6pqgj71r0850b0cd95yxx0d52zax016i-libunistring-1.2 [...]
│   │   └───/nix/store/qwjjm4j652ck9izaid7bz63s4hd5bnha-libidn2-2.3.7 [...]
│   └───/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36 [...]
└───/nix/store/97f3gw9vpyxvwjv2i673isvg92q65mwn-gcc-13.3.0-lib
    ├───/nix/store/nhdjqagplar2fdrqnrxlab8vg9i36b3d-gcc-13.3.0-libgcc
    ├───/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36 [...]
    └───/nix/store/97f3gw9vpyxvwjv2i673isvg92q65mwn-gcc-13.3.0-lib [...]
/nix/store/fr45ms4qa181m5896qp0dvypy6qy1a3h-python3.12-ruff-0.7.4-bin
├───/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36 [...]
├───/nix/store/97f3gw9vpyxvwjv2i673isvg92q65mwn-gcc-13.3.0-lib [...]
└───/nix/store/b64yimnj6ckkdn17r77zllwj0bxvb4ky-jemalloc-5.3.0
    ├───/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36 [...]
    ├───/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37
    │   ├───/nix/store/pacbfvpzqz2mksby36awvbcn051zcji3-glibc-2.40-36 [...]
    │   └───/nix/store/0irlcqx2n3qm6b1pc9rsd2i8qpvcccaj-bash-5.2p37 [...]
    ├───/nix/store/97f3gw9vpyxvwjv2i673isvg92q65mwn-gcc-13.3.0-lib [...]
    └───/nix/store/b64yimnj6ckkdn17r77zllwj0bxvb4ky-jemalloc-5.3.0 [...]
```
the [`find_uv_bin`](https://github.com/astral-sh/uv/blob/main/python/uv/_find_uv.py#L8) helper method still needs to be patched up in a similar fashion as ruff:
https://github.com/NixOS/nixpkgs/blob/d440628dda319389a2c9a104a06e50db4f8c19fa/pkgs/by-name/ru/ruff/package.nix#L36
