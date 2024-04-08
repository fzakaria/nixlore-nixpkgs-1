From: "msfjarvis" <msfjarvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_45_=E2=86=92_46?=
Date: Mon, 08 Apr 2024 15:50:03 +0000
Message-ID: <291339.c2043105238@nixpkgs.nixlore.dev>
In-Reply-To: <291339@nixpkgs.nixlore.dev>
References: <291339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291339#issuecomment-2043105238
X-GitHub-Login: msfjarvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to take this branch for a test run but `webkitgtk` failed to compile for me on x86_64-linux, the full log is [here](https://gist.github.com/msfjarvis/0cf607f0857f190247f380b11c28e103) and I've snipped the failing bit below and attached `nix-info` output

Details
```
webkitgtk> FAILED: Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/__/__/JavaScriptCore/DerivedSources/unified-sources/UnifiedSource-f0a787a9-2.cpp.o
webkitgtk> /nix/store/ac1hb5dc2z4biwgy8mjrhlifffkkrvdq-gcc-wrapper-13.2.0/bin/g++ -DBUILDING_GTK__=1 -DBUILDING_JavaScriptCore -DBUILDING_WEBKIT=1 -DBUILDING_WITH_CMAKE=1 -DBWRAP_EXECUTABLE=\"/nix/store/9ah5hix1g97gqqq907130zfw42hzp8c7-bubblewrap-0.8.0/bin/bwrap\" -DDBUS_PROXY_EXECUTABLE=\"/nix/store/i9m74dmri0niywb62shj4xml74rwrv59-xdg-dbus-proxy-0.1.5/bin/xdg-dbus-proxy\" -DGETTEXT_PACKAGE=\"WebKitGTK-4.0\" -DHAVE_CONFIG_H=1 -DJSC_GLIB_API_ENABLED -DJavaScriptCore_EXPORTS -DPAS_BMALLOC=1 -DSTATICALLY_LINKED_WITH_WTF -DSTATICALLY_LINKED_WITH_bmalloc -I/build/webkitgtk-2.44.0/build/JavaScriptCore/Headers -I/build/webkitgtk-2.44.0/build -I/build/webkitgtk-2.44.0/Source/JavaScriptCore -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/API -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/assembler -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/b3 -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/b3/air -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/bindings -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/builtins -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/bytecode -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/bytecompiler -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/dfg -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/disassembler -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/disassembler/ARM64 -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/disassembler/zydis/Zydis -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/domjit -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/ftl -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/fuzzilli -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/heap -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/debugger -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/inspector -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/inspector/agents -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/inspector/augmentable -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/inspector/remote -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/interpreter -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/jit -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/llint -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/parser -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/profiler -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/runtime -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/tools -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/wasm -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/wasm/js -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/yarr -I/build/webkitgtk-2.44.0/build/JavaScriptCore/DerivedSources -I/build/webkitgtk-2.44.0/build/JavaScriptCore/DerivedSources/inspector -I/build/webkitgtk-2.44.0/build/JavaScriptCore/DerivedSources/runtime -I/build/webkitgtk-2.44.0/build/JavaScriptCore/DerivedSources/yarr -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/API/glib -I/build/webkitgtk-2.44.0/build/JavaScriptCoreGLib/DerivedSources -I/build/webkitgtk-2.44.0/build/JavaScriptCoreGLib/DerivedSources/jsc -I/build/webkitgtk-2.44.0/build/JavaScriptCoreGLib/Headers -I/build/webkitgtk-2.44.0/Source/JavaScriptCore/inspector/remote/glib -I/build/webkitgtk-2.44.0/build/WTF/Headers -I/build/webkitgtk-2.44.0/build/bmalloc/Headers -isystem /nix/store/pg8amg5ypi1sg721i8yd6mjvjh9zlkzj-glib-2.80.0-dev/include/glib-2.0 -isystem /nix/store/wwcasd7icw838309237ngb3c9x55yhgp-glib-2.80.0/lib/glib-2.0/include -fdiagnostics-color=always -Wextra -Wall -pipe -fmax-errors=20 -Wno-odr -Wno-stringop-overread -Wno-stringop-overflow -Wno-nonnull -Wno-array-bounds -Wno-expansion-to-defined -Wno-noexcept-type -Wno-psabi -Wno-misleading-indentation -Wno-maybe-uninitialized -Wundef -Wpointer-arith -Wmissing-format-attribute -Wformat-security -Wcast-align -Wno-tautological-compare  -fno-strict-aliasing -fno-exceptions -fno-rtti -O3 -DNDEBUG -std=c++20 -fPIC -fvisibility=hidden -ffp-contract=off -MD -MT Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/__/__/JavaScriptCore/DerivedSources/unified-sources/UnifiedSource-f0a787a9-2.cpp.o -MF Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/__/__/JavaScriptCore/DerivedSources/unified-sources/UnifiedSource-f0a787a9-2.cpp.o.d -o Source/JavaScriptCore/CMakeFiles/JavaScriptCore.dir/__/__/JavaScriptCore/DerivedSources/unified-sources/UnifiedSource-f0a787a9-2.cpp.o -c /build/webkitgtk-2.44.0/build/JavaScriptCore/DerivedSources/unified-sources/UnifiedSource-f0a787a9-2.cpp
webkitgtk> {standard input}: Assembler messages:
webkitgtk> {standard input}: Error: open CFI at the end of file; missing .cfi_endproc directive
webkitgtk> g++: fatal error: Killed signal terminated program cc1plus
```
nix-info
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.12-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240406.9e7f26f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.21.1`
 - nixpkgs: `/nix/store/vvc1sjmsc1brf4fp6dpjv0z5fcjgspr8-source`

```
