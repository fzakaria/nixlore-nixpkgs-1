From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 2.6.0 -> 2.6.4
Date: Tue, 24 Jun 2025 23:19:42 +0000
Message-ID: <411452.c3002135936@nixpkgs.nixlore.dev>
In-Reply-To: <411452@nixpkgs.nixlore.dev>
References: <411452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411452#issuecomment-3002135936
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 411452`

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/15863368113

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- vcv-rack

---
### `aarch64-linux` (sandbox = true)

  :x: 1 package failed to build:

- vcv-rack

---

Error logs: `aarch64-linux`

vcv-rack
<pre>                 from src/core/Notes.cpp:1:
include/dsp/convert.hpp:17:1: warning: 'gcc_struct' attribute directive ignored [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   17 | Int24 {
      | ^~~~~
g++ -std=c++11 -Wsuggest-override  -Iinclude -Idep/include -fPIC -fno-gnu-unique -MMD -MP -g -O3 -funsafe-math-optimizations -fno-omit-frame-pointer -Wall -Wextra -Wno-unused-parameter -march=armv8-a+fp+simd  -c -o build/src/core/plugin.cpp.o src/core/plugin.cpp
In file included from include/rack.hpp:122,
                 from src/core/plugin.hpp:1,
                 from src/core/plugin.cpp:1:
include/dsp/convert.hpp:17:1: warning: 'gcc_struct' attribute directive ignored [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wattributes-Wattributes8;;]
   17 | Int24 {
      | ^~~~~
g++ -std=c++11 -Wsuggest-override  -Iinclude -Idep/include -fPIC -fno-gnu-unique -MMD -MP -g -O3 -funsafe-math-optimizations -fno-omit-frame-pointer -Wall -Wextra -Wno-unused-parameter -march=armv8-a+fp+simd  -c -o build/src/dsp/minblep.cpp.o src/dsp/minblep.cpp
g++ -std=c++11 -Wsuggest-override  -Iinclude -Idep/include -fPIC -fno-gnu-unique -MMD -MP -g -O3 -funsafe-math-optimizations -fno-omit-frame-pointer -Wall -Wextra -Wno-unused-parameter -march=armv8-a+fp+simd  -c -o build/src/engine/Cable.cpp.o src/engine/Cable.cpp
g++ -std=c++11 -Wsuggest-override  -Iinclude -Idep/include -fPIC -fno-gnu-unique -MMD -MP -g -O3 -funsafe-math-optimizations -fno-omit-frame-pointer -Wall -Wextra -Wno-unused-parameter -march=armv8-a+fp+simd  -c -o build/src/engine/Engine.cpp.o src/engine/Engine.cpp
src/engine/Engine.cpp: In function 'void rack::engine::cpuPause()':
src/engine/Engine.cpp:28:9: error: '__yield' was not declared in this scope; did you mean '__ynl'?
   28 |         __yield();
      |         ^~~~~~~
      |         __ynl
make: *** [compile.mk:79: build/src/engine/Engine.cpp.o] Error 1</pre>
