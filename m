From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect: enable Yubikey support
Date: Tue, 30 Jul 2024 09:09:32 +0000
Message-ID: <325955.c2257860615@nixpkgs.nixlore.dev>
In-Reply-To: <325955@nixpkgs.nixlore.dev>
References: <325955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325955#issuecomment-2257860615
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly this broke macOS support:
```
  CC       libopenconnect_la-yubikey.lo
In file included from yubikey.c:64:
/nix/store/czlylyj49rl0bicqr9sq63qc9rar30fi-pcsclite-2.2.3-dev/include/PCSC/winscard.h:41:10: error: 'pcsclite.h' file not found with <angled> include; use >
#include <pcsclite.h>
         ^
In file included from yubikey.c:64:
In file included from /nix/store/czlylyj49rl0bicqr9sq63qc9rar30fi-pcsclite-2.2.3-dev/include/PCSC/winscard.h:41:
/nix/store/czlylyj49rl0bicqr9sq63qc9rar30fi-pcsclite-2.2.3-dev/include/PCSC/pcsclite.h:45:10: error: 'wintypes.h' file not found with <angled> include; use >
#include <wintypes.h>
         ^
2 errors generated.
make[1]: *** [Makefile:1540: libopenconnect_la-yubikey.lo] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-openconnect-9.12.drv-0/openconnect-9.12'
make: *** [Makefile:922: all] Error 2
```
