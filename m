From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.{kenlm,pyctcdecode}: init at 0.{3,5}.0
Date: Fri, 23 May 2025 23:57:27 +0000
Message-ID: <410349.c2906055191@nixpkgs.nixlore.dev>
In-Reply-To: <410349@nixpkgs.nixlore.dev>
References: <410349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410349#issuecomment-2906055191
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410349`
Commit: `1bc5c64512388c16858a1cfbec7b61513c799850`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.pyctcdecode
- python312Packages.pyctcdecode.dist
- python313Packages.kenlm
- python313Packages.kenlm.dist
- python313Packages.pyctcdecode
- python313Packages.pyctcdecode.dist

  :white_check_mark: 2 packages built:

- python312Packages.kenlm
- python312Packages.kenlm.dist

---

Error logs: `x86_64-linux`

python312Packages.pyctcdecode
<pre>Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { "action": "setPhase", "phase": "installCheckPhase" }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Running phase: unittestCheckPhase
@nix { "action": "setPhase", "phase": "unittestCheckPhase" }
Executing unittestCheckPhase
unittest flags: ''

----------------------------------------------------------------------
Ran 0 tests in 0.000s

NO TESTS RAN</pre>

python313Packages.kenlm
<pre>/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/include/python3.13/cpython/longobject.h:111:17: note: declared here
  111 | PyAPI_FUNC(int) _PyLong_AsByteArray(PyLongObject* v,
      |                 ^~~~~~~~~~~~~~~~~~~
python/kenlm.cpp: In function ‘long int __Pyx_PyInt_As_long(PyObject*)’:
python/kenlm.cpp:9896:46: error: too few arguments to function ‘int _PyLong_AsByteArray(PyLongObject*, unsigned char*, size_t, int, int, int)’
 9896 |                 int ret = _PyLong_AsByteArray((PyLongObject *)v,
      |                           ~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~
 9897 |                                               bytes, sizeof(val),
      |                                               ~~~~~~~~~~~~~~~~~~~
 9898 |                                               is_little, !is_unsigned);
      |                                               ~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/include/python3.13/cpython/longobject.h:111:17: note: declared here
  111 | PyAPI_FUNC(int) _PyLong_AsByteArray(PyLongObject* v,
      |                 ^~~~~~~~~~~~~~~~~~~
python/kenlm.cpp: In function ‘PyObject* __Pyx_PyGen_Send(PyGenObject*, PyObject*)’:
python/kenlm.cpp:10432:13: error: ‘_PyGen_SetStopIterationValue’ was not declared in this scope; did you mean ‘__Pyx_PyGen__FetchStopIterationValue’?
10432 |             _PyGen_SetStopIterationValue(result);
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
      |             __Pyx_PyGen__FetchStopIterationValue
error: command '/nix/store/0fsnicvfpf55nkza12cjnad0w84d6ba7-gcc-wrapper-14.2.1.20250322/bin/g++' failed with exit code 1</pre>
