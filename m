From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcalc: fix consumers clang-19 build
Date: Sat, 04 Jan 2025 11:03:44 +0000
Message-ID: <370547.c2571254946@nixpkgs.nixlore.dev>
In-Reply-To: <370547@nixpkgs.nixlore.dev>
References: <370547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370547#issuecomment-2571254946
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm doing a local build so I can see what the `pxd` file expands to. but from what I can tell there weren't any conflicts.
>
> I don't think that either implementation really matter as the code is going to end up getting compiled to the exact same thing.

headers for generated code for python bindings
```
#include "Python.h"
#include <stddef.h>
    #include "longintrepr.h"
    #include <stdint.h>
#include "pythread.h"
#include <math.h>
#include "lcalc_sage.h"
#include <string.h>
#include <stdio.h>
#include "struct_signals.h"
#include "gmp.h"
#include <stdint.h>
#include "mpfr.h"
#include <omp.h>
    #include <cstdlib>
#include <string.h>
#include <string.h>
#include <string.h>
  #include "frameobject.h"
  #include "internal/pycore_frame.h"
  #include "frameobject.h"
#include <structmember.h>
#include <stdalign.h>
#include "macros.h"
#include "string_impl.h"
#include "cython_metaclass.h"
#include "compile.h"
#include "frameobject.h"
#include "traceback.h"
  #include "internal/pycore_frame.h"
#include <string.h>
```
so nothing that conflicts. however, your PR is fine. it compiles fine on clang-19 darwin (haven't tried sage but assume it will be fine) so let's just go with that.
