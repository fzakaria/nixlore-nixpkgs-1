From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_curl-impersonate_0.8.0_=E2=86=92_0.8.2?=
Date: Sat, 04 Jan 2025 19:06:57 +0000
Message-ID: <369972.c2571385413@nixpkgs.nixlore.dev>
In-Reply-To: <369972@nixpkgs.nixlore.dev>
References: <369972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369972#issuecomment-2571385413
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it doesn't seem to be as simple as just pointing to the other repo.

After fixing a few things, it fails to build due to a compiler incompatibility apparently:
```
error: builder for '/nix/store/v5alf843wbr70glnmapk1ik4py99244h-curl-impersonate-chrome-0.8.2.drv' failed with exit code 2;
       last 25 log lines:
       > checking whether to enable debug build options... no
       > checking whether to enable compiler optimizer... (assumed) yes
       > checking whether to enable strict compiler warnings... no
       > checking whether to enable compiler warnings as errors... no
       > checking whether to enable curl debug memory tracking... no
       > checking whether to enable hiding of library internal symbols... yes
       > checking whether to enable c-ares for DNS lookups... no
       > checking whether to disable dependency on -lrt... (assumed no)
       > checking whether to enable ECH support... yes
       > checking for path separator... :
       > checking for sed... /nix/store/abm77lnrkrkb58z6xp1qwjcr1xgkcfwm-gnused-4.9/bin/sed
       > checking for grep... /nix/store/aap6cq56amx4mzbyxp2wpgsf1kqjcr1f-gnugrep-3.11/bin/grep
       > checking that grep -E works... yes
       > configure: using LIBS: -pthread -lc++
       > configure: LIBS note: LIBS should only be used to specify libraries (-lname).
       > configure: using LDFLAGS: -lc++
       > configure: LDFLAGS note: LDFLAGS should only be used to specify linker flags, not libraries. Use LIBS for: -lc++
       > configure: WARNING: Continuing even with errors mentioned immediately above this line.
       > checking for a BSD-compatible install... /nix/store/4s9rah4cwaxflicsk5cndnknqlk9n4p3-coreutils-9.5/bin/install -c
       > checking for gcc... gcc
       > checking whether the C compiler works... no
       > configure: error: in '/build/source/curl-8_7_1':
       > configure: error: C compiler cannot create executables
       > See 'config.log' for more details
       > make: *** [Makefile:245: curl-8_7_1/.chrome] Error 77
       For full logs, run 'nix log /nix/store/v5alf843wbr70glnmapk1ik4py99244h-curl-impersonate-chrome-0.8.2.drv'.
```

I cannot be bothered to fix this right now so it'll probably remain in this version until someone else decides to do it.
My changes are on https://github.com/GGG-KILLER/nixpkgs/tree/curl-impersonate-upgrade if anyone wants to try to make it work.

The way this package works is really hacky and I'd rather just redo it based on the nix build system instead of using its hacky Makefile-based method.
