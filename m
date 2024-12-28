From: "lalityalamanchili" <lalityalamanchili@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Sat, 28 Dec 2024 11:08:25 +0000
Message-ID: <368765.c2564298145@nixpkgs.nixlore.dev>
In-Reply-To: <368765@nixpkgs.nixlore.dev>
References: <368765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368765#issuecomment-2564298145
X-GitHub-Login: lalityalamanchili
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @donovanglover I still seem to be getting kitty 0.38.0 and not 0.38.1 in nixpkgs-unstable

result of nix log /nix/store/...-kitty-0.38.0.drv

```
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/g482rlf34rbi7hg16aigd4nniqsnn7l6-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/update-on-ox
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/f5aqar9b3852nwyyk9m6cgsmfzzxqj4s-fix-test_ssh_env_vars.patch
patching file kitty_tests/ssh.py
Hunk #1 succeeded at 255 with fuzz 2 (offset -17 lines).
applying patch /nix/store/xkh4vkpbd53i7vrmjslmznxghsi8qkfx-zsh-compinit.patch
patching file kitty_tests/ssh.py
Hunk #1 succeeded at 258 with fuzz 2 (offset -10 lines).
applying patch /nix/store/pq4w6nf0p1wrcwqmy1v4c1xybz2m11w4-disable-test_ssh_bootstrap_with_different_launchers.patch
patching file kitty_tests/ssh.py
Hunk #1 succeeded at 150 (offset -16 lines).
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
^M[1/83] Compiling kitty/screen.c ...^M[2/83] Compiling [cocoa] glfw/cocoa_window.m ...^M[3/83] Compiling kitty/glfw.c ...^M[4/83] Compiling kitty/graphics.c ...^M[5/83] Compiling kitty/fonts.c ...^M[6/83] Compiling kitty/child-monitor.c ...^M[7/83] Compiling kitty/shaders.c ...^M[8/83] Compiling kitty/core_text.m ...^M[9/83] Compiling kitty/state.c ...^M[10/83] Compiling kitty/unicode-data.c ...^M[11/83] Compiling kitty/vt-parser.c ... done
Compiling kitty/core_text.m ...
clang -MMD -DNDEBUG -DGL_SILENCE_DEPRECATION -Wextra -Wfloat-conversion -Wno-missing-field-initializers -Wall -Wstrict-prototypes -std=c11 -pedantic-errors -Werror -O3 -fwrapv -fstack-protector-strong -pipe -fvisibility=hidden -fno-plt -D_FORTIFY_SOURCE=2 -mbranch-protection=standard -pthread -I/nix/store/6vxyvh4baw9p12slrgdzk4wp86pgkkcd-libpng-apng-1.6.43-dev/include/libpng16 -I/nix/store/s4il98icjifwi5h3ja99r99zzn1j0bya-lcms2-2.16-dev/include -I/nix/store/qkab5xb22ic1qm059g9x7g5p621f729q-simde-0.8.2/include -I/nix/store/l2nvwi0k7nk9azm42yr6zkf2b2bmf0y7-openssl-3.3.2-dev/include -I/nix/store/jc1hpgns6synd5hh8h8c3jpy6k2avgmg-harfbuzz-10.1.0-dev/include/harfbuzz -I/nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/include/python3.12 -c kitty/core_text.m -o build/fast_data_types-kitty-core_text.m.o
kitty/core_text.m:1110:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
 1110 |     METHODB(display_name, METH_NOARGS),
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
  141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
      |                                         ^~~~~~~~~~~~~~~~~
kitty/core_text.m:1111:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
 1111 |     METHODB(postscript_name, METH_NOARGS),
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
  141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
      |                                         ^~~~~~~~~~~~~~~~~
kitty/core_text.m:1112:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
 1112 |     METHODB(get_variable_data, METH_NOARGS),
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
  141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
      |                                         ^~~~~~~~~~~~~~~~~
kitty/core_text.m:1115:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
 1115 |     METHODB(get_variation, METH_NOARGS),
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
kitty/data-types.h:141:41: note: expanded from macro 'METHODB'
  141 | #define METHODB(name, arg_type) {#name, (PyCFunction)name, arg_type, ""}
      |                                         ^~~~~~~~~~~~~~~~~
kitty/core_text.m:1116:5: error: cast from 'PyObject *(*)(CTFace *)' (aka 'struct _object *(*)(CTFace *)') to 'PyCFunction' (aka 'struct _object *(*)(struct _object *, struct _object *)') converts to incompatible function type [-Werror,-Wcast-function-type-mismatch]
```
