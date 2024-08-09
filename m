From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tensorflow (when overriding any of its dependencies)
Date: Fri, 09 Aug 2024 14:50:43 +0000
Message-ID: <333474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333474
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `cd` to the Nixpkgs package repository and `git switch` to commit 09db61de02c9cd8908feac3651752e0f3f5ad3ee.
2. build *tensorflow* by `nix-build --no-out-link --expr "let lib = import ./lib; pkgs = import ./. { }; in (pkgs.python311.override { packageOverrides = final: prev: { tensorboard = prev.tensorboard.overridePythonAttrs (previousPythonAttrs: { }); }; }).pkgs.tensorflow"`.

### Build log
```
error: collision between `/nix/store/hlcxhxvhk1ipqk700x5ckg2ddn1rjx1g-python3.11-grpcio-1.64.1/lib/python3.11/site-packages/grpcio-1.64.1.dist-info/RECORD' and `/nix/store/ipxrpcwzdfw8rzvx1nd07q1di1n7k0qg-python3.11-grpcio-1.64.1/lib/python3.11/site-packages/grpcio-1.64.1.dist-info/RECORD'
error: builder for '/nix/store/hx4a3vv4015k6k14lz074px21nmxwjmz-python3-3.11.9-env.drv' failed with exit code 255;
       last 10 log lines:
       > sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
       > sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
       > sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
       > sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
       > sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
       > sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
       > sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
       > sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
       > sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
       > error: collision between `/nix/store/hlcxhxvhk1ipqk700x5ckg2ddn1rjx1g-python3.11-grpcio-1.64.1/lib/python3.11/site-packages/grpcio-1.64.1.dist-info/RECORD' and `/nix/store/ipxrpcwzdfw8rzvx1nd07q1di1n7k0qg-python3.11-grpcio-1.64.1/lib/python3.11/site-packages/grpcio-1.64.1.dist-info/RECORD'
       For full logs, run 'nix log /nix/store/hx4a3vv4015k6k14lz074px21nmxwjmz-python3-3.11.9-env.drv'.
error: 1 dependencies of derivation '/nix/store/x4c1ybvg6dd8gd3il9byncsavymzwa0m-tensorflow-2.13.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/94jggvcjk7slkqp81iy9imy5dz4s8ai7-python3.11-tensorflow-2.13.0.drv' failed to build
```
Full build log:

https://gist.github.com/ShamrockLee/65f873ecacfe63ab41b245c3e6e192bd#file-tensorflow_nix_log_nixpkgs_09db61d-txt

### Additional context

Unlike other TensorFlow file collisions (#329378, #323965), in which non-overridden versions of the same dependencies are included in the user-defined Python environment, the problem of this build failure lies in the overriding functionality.

### Notify maintainers

@abbradar

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.37, NixOS, 24.05 (Uakari), 24.05.20240707.1948467`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.4`
 - nixpkgs: `/nix/store/k251vbbhlk91xwjkxnma7g545i5avhah-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333474
