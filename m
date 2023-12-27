From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bmake updates
Date: Wed, 27 Dec 2023 10:47:34 +0000
Message-ID: <276934.c1870184226@nixpkgs.nixlore.dev>
In-Reply-To: <276934@nixpkgs.nixlore.dev>
References: <276934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276934#issuecomment-1870184226
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- kgt
- libfsm

  3 packages built:

- bmake
- bozohttpd
- bozohttpd-minimal

but neither failure looks bmake related.

kgt
```
       > ld: warning: __LD,__compact_unwind entries for _lx_wsn_dynclear overlap at offset 0xD8
       > ld: warning: __LD,__compact_unwind entries for _lx_wsn_dynclear overlap at offset 0x340
       > ld: too many compact unwind infos in function _abnf_input file 'build/lib/abnf.o' for architecture arm64
       > clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
libfsm
```
       > bmake: stopped in /private/tmp/nix-build-libfsm-0.1pre2987_087e3389.drv-0/source
       > ld: malformed __eh_frame section: CIE ID is not zero file 'build/lib/libre.opic'
       > *** [build/lib/libre.dylib] Error code 1
```
