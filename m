From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antlr4_13: fix Issue #379757
Date: Sun, 30 Mar 2025 20:46:14 +0000
Message-ID: <391183.c2764738334@nixpkgs.nixlore.dev>
In-Reply-To: <391183@nixpkgs.nixlore.dev>
References: <391183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391183#issuecomment-2764738334
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the `python313Packages.nototools` build locally and it looks like it is unrelated:

```
       > gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -I/nix/store/ll9dm3r87v4r46a0km0zck4968m60vys-libxcrypt-4.4.38/include -fPIC -Iast27/Include -I/nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/include/python3.13 -c ast27/Custom/typed_ast.c -o build/temp.linux-x86_64-cpython-313/ast27/Custom/typed_ast.o
       > In file included from /nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/include/python3.13/pyport.h:358,
       >                  from /nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/include/python3.13/Python.h:63,
       >                  from ast27/Custom/typed_ast.c:1:
       > ast27/Custom/../Include/compile.h:12:12: error: unknown type name ‘PyFutureFeatures’
       >    12 | PyAPI_FUNC(PyFutureFeatures *) PyFuture_FromAST(struct _mod *, const char *);
       >       |            ^~~~~~~~~~~~~~~~
       > /nix/store/njpnqszjaj6k38cp4466ygn74n392xy1-python3-3.13.2/include/python3.13/exports.h:94:53: note: in definition of macro ‘PyAPI_FUNC’
       >    94 | #       define PyAPI_FUNC(RTYPE) Py_EXPORTED_SYMBOL RTYPE
```
