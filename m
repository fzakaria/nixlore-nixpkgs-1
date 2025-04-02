From: "einetuer" <einetuer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: zls
Date: Wed, 02 Apr 2025 22:37:56 +0000
Message-ID: <395151.c2773885741@nixpkgs.nixlore.dev>
In-Reply-To: <395151@nixpkgs.nixlore.dev>
References: <395151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395151#issuecomment-2773885741
X-GitHub-Login: einetuer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a way more extensive diff (6172 lines)

It seems some `__anon` symbol names shift by 1, maybe linker related? (https://github.com/search?q=repo%3Aziglang%2Fzig%20__anon&type=code)

When I build via `zig build` the resulting binaries dont have this problem, although they do differ in the referenced cache part. 

Not sure what to do now, just gonna put this here

diffoscope output:
```
--- /nix/store/hn6rkr48278lmg29f1p9jms7lp37brhm-zls-0.14.0/
+++ /nix/store/hn6rkr48278lmg29f1p9jms7lp37brhm-zls-0.14.0.check/
│   --- /nix/store/hn6rkr48278lmg29f1p9jms7lp37brhm-zls-0.14.0/bin
├── +++ /nix/store/hn6rkr48278lmg29f1p9jms7lp37brhm-zls-0.14.0.check/bin
│ │   --- /nix/store/hn6rkr48278lmg29f1p9jms7lp37brhm-zls-0.14.0/bin/zls
│ ├── +++ /nix/store/hn6rkr48278lmg29f1p9jms7lp37brhm-zls-0.14.0.check/bin/zls
│ │ ├── readelf --wide --symbols {}
│ │ │ @@ -1,15 +1,15 @@
│ │ │
│ │ │  Symbol table '.symtab' contains 5160 entries:
│ │ │     Num:    Value          Size Type    Bind   Vis      Ndx Name
│ │ │       0: 0000000000000000     0 NOTYPE  LOCAL  DEFAULT  UND
│ │ │       1: 000000000108bc80    51 FUNC    LOCAL  DEFAULT    4 ubsan_rt.TypeDescriptor.getName
│ │ │ +     2: 000000000104af88     7 OBJECT  LOCAL  DEFAULT    1 __anon_1979
│ │ │ +     3: 000000000104af71     9 OBJECT  LOCAL  DEFAULT    1 __anon_1982
│ │ │ +     4: 00000000012a97d0   786 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_1995
│ │ │ -     2: 000000000104af88     7 OBJECT  LOCAL  DEFAULT    1 __anon_1980
│ │ │ -     3: 000000000104af71     9 OBJECT  LOCAL  DEFAULT    1 __anon_1983
│ │ │ -     4: 00000000012a97d0   786 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_1996
│ │ │       5: 000000000108e2e0   427 FUNC    LOCAL  DEFAULT    4 mem.indexOfSentinel__anon_6412
│ │ │       6: 00000000012aed50    41 FUNC    LOCAL  DEFAULT    4 debug.FullPanic((function 'defaultPanic')).sentinelMismatch__anon_2653
│ │ │       7: 000000000108e1d0   203 FUNC    LOCAL  DEFAULT    4 io.GenericWriter(*io.fixed_buffer_stream.FixedBufferStream([]u8),error{NoSpaceLeft},(function 'write')).typeErasedWriteFn
│ │ │       8: 000000000108e490  1241 FUNC    LOCAL  DEFAULT    4 fmt.formatBuf__anon_6489
│ │ │       9: 00000000010260a8    19 OBJECT  LOCAL  DEFAULT    1 __anon_3304
│ │ │      10: 000000000108ca00  6087 FUNC    LOCAL  DEFAULT    4 fmt.formatType__anon_3376
│ │ │      11: 00000000010260bb     3 OBJECT  LOCAL  DEFAULT    1 __anon_3390
│ │ │ @@ -17,94 +17,94 @@
│ │ │      13: 00000000012ae630    41 FUNC    LOCAL  DEFAULT    4 debug.FullPanic((function 'defaultPanic')).outOfBounds
│ │ │      14: 00000000012aa130    39 FUNC    LOCAL  DEFAULT    4 debug.FullPanic((function 'defaultPanic')).integerOverflow
│ │ │      15: 00000000012aed20    41 FUNC    LOCAL  DEFAULT    4 debug.FullPanic((function 'defaultPanic')).startGreaterThanEnd
│ │ │      16: 00000000012ae6c0  1582 FUNC    LOCAL  DEFAULT    4 debug.defaultPanic
│ │ │      17: 00000000012af190    52 FUNC    LOCAL  DEFAULT    4 debug.FullPanic((function 'defaultPanic')).unwrapError
│ │ │      18: 00000000010595df    16 OBJECT  LOCAL  DEFAULT    1 __anon_2439
│ │ │      19: 00000000012ae660    39 FUNC    LOCAL  DEFAULT    4 debug.FullPanic((function 'defaultPanic')).memcpyAlias
│ │ │ +    20: 00000000012a9af0   786 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2004
│ │ │ -    20: 00000000012a9af0   786 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2005
│ │ │      21: 00000000010260dd     3 OBJECT  LOCAL  DEFAULT    1 __anon_3733
│ │ │ +    22: 00000000012a9e10   786 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2013
│ │ │ -    22: 00000000012a9e10   786 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2014
│ │ │      23: 00000000010260e0     3 OBJECT  LOCAL  DEFAULT    1 __anon_3829
│ │ │ +    24: 00000000012aa8f0  1505 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2142
│ │ │ -    24: 00000000012aa8f0  1505 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2143
│ │ │      25: 00000000012aa160    39 FUNC    LOCAL  DEFAULT    4 debug.FullPanic((function 'defaultPanic')).castTruncatedData
│ │ │ +    26: 00000000012aa190  1886 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2126
│ │ │ -    26: 00000000012aa190  1886 FUNC    LOCAL  DEFAULT    4 debug.panicExtra__anon_2127
│ │ │      27: 0000000001043ba3    17 OBJECT  LOCAL  DEFAULT    1 __anon_2474
│ │ │      28: 0000000001044d80    28 OBJECT  LOCAL  DEFAULT    1 __anon_2482
...
```

nix-info:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250315.c80f6a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.5`
 - nixpkgs: `/nix/store/alzxn3hjisc84hrlv44x6hni48crww26-source`
```
