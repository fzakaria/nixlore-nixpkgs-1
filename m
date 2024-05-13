From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hash mismatch in qemu-8.2.3
Date: Mon, 13 May 2024 22:51:18 +0000
Message-ID: <311497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311497
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-prefetch-url https://download.qemu.org/qemu-8.2.3.tar.xz 
path is '/nix/store/hv1fyagi0acym5xlws4gjmj54qz4nvl3-qemu-8.2.3.tar.xz'
0r4raqm2rcaswivgp0ryl8r9m0pns5mqgi01fqqmb540csrpyx6w
$ nix hash to-sri --type sha256 0r4raqm2rcaswivgp0ryl8r9m0pns5mqgi01fqqmb540csrpyx6w
sha256-3HR/s2aAlFUxdgHEh2vR9oKaMqI+g/t25FqxLCpWmWQ=
```

The hash in nixpkgs/master right now is:

```nix
  version = "8.2.3";

  src = fetchurl {
    url = "https://download.qemu.org/qemu-${finalAttrs.version}.tar.xz";
    hash = "sha256-d1sRjKpjZiCnr0saFWRFoaKA9a1Ss7y7F/jilkhB21g=";
  };
```

I had both tarballs kicking around, so I checked the differences:

```patch
diff -rc good/qemu-8.2.3/roms/seabios/.version sus/qemu-8.2.3/roms/seabios/.version
*** good/qemu-8.2.3/roms/seabios/.version       2024-04-24 09:09:59.000000000 -0700
--- sus/qemu-8.2.3/roms/seabios/.version        2024-04-24 13:15:10.000000000 -0700
***************
*** 1 ****
! rel-1.16.3-0-ga6ed6b70
--- 1 ----
! rel-1.16.3-0-ga6ed6b7
Only in good/qemu-8.2.3/subprojects: dtc

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/311497
