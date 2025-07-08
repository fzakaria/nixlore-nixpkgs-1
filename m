From: "bandithedoge" <bandithedoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv2vst: init at 0-unstable-2020-06-06
Date: Tue, 08 Jul 2025 20:06:27 +0000
Message-ID: <423593.c3050163493@nixpkgs.nixlore.dev>
In-Reply-To: <423593@nixpkgs.nixlore.dev>
References: <423593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423593#issuecomment-3050163493
X-GitHub-Login: bandithedoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423593`

Logs: https://github.com/bandithedoge/nixpkgs-review-gha/actions/runs/16153200961

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lv2vst

---
### `aarch64-linux`

  :x: 1 package failed to build:

- lv2vst

---

Error logs: `aarch64-linux`

lv2vst
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j4 SHELL=/nix/store/840zd1vd2kqwsraq0xfyrsrnrvsancjf-bash-5.2p37/bin/bash PREFIX=\$\(out\) VSTDIR=\$\(out\)/lib/vst
g++  -I. -Isrc -Wall -Wno-parentheses -msse -msse2 -ffast-math -fomit-frame-pointer -O3 -fno-finite-math-only -DNDEBUG -fvisibility=hidden -fdata-sections -ffunction-sections -mfpmath=sse -fPIC -pthread \
	-Iinclude/ -Ilib/sord/ -Ilib/lilv/ \
	-o lv2vst.so \
	src/instantiate.cc src/loadlib.cc src/lv2ttl.cc src/lv2vst.cc src/lv2vstui.cc src/state.cc src/vstmain.cc src/worker.cc \
	lib/lilv/collections.c lib/lilv/instance.c lib/lilv/lib.c lib/lilv/node.c lib/lilv/plugin.c lib/lilv/pluginclass.c lib/lilv/port.c lib/lilv/query.c lib/lilv/scalepoint.c lib/lilv/state.c lib/lilv/ui.c lib/lilv/util.c lib/lilv/world.c lib/lilv/zix/tree.c lib/serd/env.c lib/serd/node.c lib/serd/reader.c lib/serd/string.c lib/serd/uri.c lib/serd/writer.c lib/sord/sord.c lib/sord/syntax.c lib/sord/zix/btree.c lib/sord/zix/digest.c lib/sord/zix/hash.c lib/sratom/sratom.c \
	-Wl,-Bstatic -Wl,-Bdynamic -Wl,--as-needed -shared -Wl,--gc-sections -Wl,-O1 -Wl,--as-needed -Wl,--strip-all -static-libgcc -static-libstdc++  -lm -ldl
g++: error: unrecognized command-line option '-msse'
g++: error: unrecognized command-line option '-msse2'
g++: error: unrecognized command-line option '-mfpmath=sse'
make: *** [Makefile:134: lv2vst.so] Error 1</pre>
