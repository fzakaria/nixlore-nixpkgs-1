From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: coreutils-full depends on bootstrap openssl
Date: Wed, 18 Oct 2023 08:47:27 +0000
Message-ID: <261781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261781
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I've built a minimal system and noticed that there are two openssls in the system closure. One of those comes via coreutils-full and is the bootstrap openssl. It's my understanding that this should not leak into the system closure.

### Steps To Reproduce
```console
$ nix-store -qR $(nix-instantiate -A pkgs.coreutils-full)| grep openssl
/nix/store/8959fxyfcpqz4bll7wz3y2h40xbzasfg-openssl-3.0.10.tar.gz.drv
/nix/store/cklrwbwi889pp2fdsswdjvn12sdy5i5j-openssl-disable-kernel-detection.patch
/nix/store/gpndc5qlbi8yiyy2wj6k8hk3rhvxrch8-openssl-3.0.10.drv

$ nix-instantiate -A pkgs.openssl
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/w413fn4wzsw1jrfs8k2xmp4v1nky3y6z-openssl-3.0.10.drv!bin

$ nix-diff /nix/store/w413fn4wzsw1jrfs8k2xmp4v1nky3y6z-openssl-3.0.10.drv /nix/store/gpndc5qlbi8yiyy2wj6k8hk3rhvxrch8-openssl-3.0.10.drv
- /nix/store/w413fn4wzsw1jrfs8k2xmp4v1nky3y6z-openssl-3.0.10.drv:{out}
+ /nix/store/gpndc5qlbi8yiyy2wj6k8hk3rhvxrch8-openssl-3.0.10.drv:{out}
• The builders do not match
    - /nix/store/xdqlrixlspkks50m9b0mpvag65m3pf2w-bash-5.2-p15/bin/bash
    + /nix/store/dsn6vl7x1hbn1akgpxync19gpx2dzy8w-bootstrap-tools/bin/bash
• The set of input derivation names do not match:
    - bash-5.2-p15
    - stdenv-linux
    + bootstrap-stage4-stdenv-linux
    + bootstrap-tools
...
```
### Expected behavior

coreutils-full depends on pkgs.openssl instead of the bootstrap openssl.

### Notify maintainers

### Metadata

This happens at least for the last couple of years in Nixpkgs. I've tested 20.03 and it has the same issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261781
