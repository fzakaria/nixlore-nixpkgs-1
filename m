From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubihsm-shell: fix linking to pcsclite.h
Date: Tue, 13 Aug 2024 04:29:30 +0000
Message-ID: <334216.c2285318158@nixpkgs.nixlore.dev>
In-Reply-To: <334216@nixpkgs.nixlore.dev>
References: <334216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334216#issuecomment-2285318158
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based on https://cache.nixos.org/log/526wj9mpch6sp0gwhfgxjhnx6bihh3h5-yubihsm-shell-2.5.0.drv:
```
[ 23%] Building C object ykhsmauth/CMakeFiles/ykhsmauth.dir/error.c.o
[ 23%] Building C object ykhsmauth/CMakeFiles/ykhsmauth.dir/ykhsmauth.c.o
In file included from /build/source/ykhsmauth/internal.h:26,
                 from /build/source/ykhsmauth/ykhsmauth.c:22:
/nix/store/rr2bj6yaa3xn23bakcrhsz756vawyzb0-pcsclite-2.2.3-dev/include/PCSC/winscard.h:41:10: fatal error: pcsclite.h: No such file or directory
   41 | #include <pcsclite.h>
      |          ^~~~~~~~~~~~
compilation terminated.
```
I'm reading this as a header file in pcsclite.dev failing to find another header in that package
