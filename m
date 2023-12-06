From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graalvmCEPackages.truffleruby: openssl issues
Date: Wed, 06 Dec 2023 07:55:58 +0000
Message-ID: <272424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272424
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The openssl patchelfs are not enough to make it work. When I execute `gem list`, I'm getting errors about mismatched versions of libssl and libcrypto:

```sh
$ nix shell github:NixOS/nixpkgs#graalvmCEPackages.truffleruby github:NixOS/nixpkgs#glibc
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
$ ldd (dirname (which truffleruby))/../lib/mri/openssl.so
/nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so: /nix/store/k3d7ny5h682kixy91iw7sm653kxyqr8d-openssl-3.0.12/lib/libssl.so: version `libssl.so.10' not found (required by /nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so)
/nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so: /nix/store/k3d7ny5h682kixy91iw7sm653kxyqr8d-openssl-3.0.12/lib/libcrypto.so: version `libcrypto.so.10' not found (required by /nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so)
/nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so: /nix/store/k3d7ny5h682kixy91iw7sm653kxyqr8d-openssl-3.0.12/lib/libcrypto.so: version `OPENSSL_1.0.1_EC' not found (required by /nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so)
/nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so: /nix/store/k3d7ny5h682kixy91iw7sm653kxyqr8d-openssl-3.0.12/lib/libcrypto.so: version `OPENSSL_1.0.2' not found (required by /nix/store/nmljnzy8kkdk46ydgakrp82gyml926cj-truffleruby-23.1.1/bin/../lib/mri/openssl.so)
```

### Steps To Reproduce

1. `$ nix shell github:NixOS/nixpkgs#graalvmCEPackages.truffleruby -c gem list`

### Expected behavior

The command should execute without errors

### Additional context
More patching seems to be needed https://github.com/oracle/truffleruby/blob/master/doc/user/installing-libssl.md

I tried to add this myself to `postFixup` but I couldn't get it to work.

### Notify maintainers

@thiagokokada 

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.2, NixOS, 23.05 (Stoat), 23.05.20231121.f836f37`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"home-manager, nixos"`
 - channels(kuba): `"home-manager, nixpkgs"`
 - nixpkgs: `/nix/store/15k1p6dyv6lsgss48d5zcqxqfkg3f401-source`
 ```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272424
