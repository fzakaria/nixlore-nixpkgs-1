From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadered: unbreak
Date: Thu, 12 Jun 2025 12:32:24 +0000
Message-ID: <388448.c2966523678@nixpkgs.nixlore.dev>
In-Reply-To: <388448@nixpkgs.nixlore.dev>
References: <388448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388448#issuecomment-2966523678
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 388448`
Commit: `e0b77214333ed4655fc198b03f38d556f0b36086`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- shadered

---

Error logs: `x86_64-linux`

shadered
<pre>  210 |                                 glVertexAttribPointer(fmtIndex, size, GL_FLOAT, GL_FALSE, 18 * sizeof(float), (void*)offset);
      |                                                                                                               ^~~~~~~~~~~~~
/build/source/src/SHADERed/Engine/GLUtils.cpp:248:112: warning: cast to pointer from integer of different size [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wint-to-pointer-cast-Wint-to-pointer-cast8;;]
  248 |                                         glVertexAttribPointer(fmtIndex, colCount, type, GL_FALSE, sizeInBytes, (void*)fmtOffset);
      |                                                                                                                ^~~~~~~~~~~~~~~~
[ 96%] Building CXX object CMakeFiles/SHADERed.dir/libs/imgui/examples/imgui_impl_opengl3.cpp.o
[ 97%] Building CXX object CMakeFiles/SHADERed.dir/libs/imgui/examples/imgui_impl_sdl.cpp.o
In file included from /build/source/libs/imgui/examples/imgui_impl_sdl.cpp:56:
/nix/store/s7f0ckw8pa6yap3a7kbn01lwy4s2a2gc-sdl2-compat-2.32.56-dev/include/SDL2/SDL_syswm.h:68:10: fatal error: X11/Xlib.h: No such file or directory
   68 | #include <X11/Xlib.h>
      |          ^~~~~~~~~~~~
compilation terminated.
make[2]: *** [CMakeFiles/SHADERed.dir/build.make:1157: CMakeFiles/SHADERed.dir/libs/imgui/examples/imgui_impl_sdl.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
/build/source/libs/ImGuiColorTextEdit/TextEditor.cpp: In member function 'TextEditor::Breakpoint& TextEditor::GetBreakpoint(int)':
/build/source/libs/ImGuiColorTextEdit/TextEditor.cpp:1628:1: warning: control reaches end of non-void function [8;;https://gcc.gnu.org/onlinedocs/gcc-14.2.0/gcc/Warning-Options.html#index-Wno-return-type-Wreturn-type8;;]
 1628 | }
      | ^
make[1]: *** [CMakeFiles/Makefile2:467: CMakeFiles/SHADERed.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
