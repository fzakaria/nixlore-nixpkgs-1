From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ir.lv2: use new src
Date: Wed, 07 Feb 2024 17:39:08 +0000
Message-ID: <286798.c1932555950@nixpkgs.nixlore.dev>
In-Reply-To: <286798@nixpkgs.nixlore.dev>
References: <286798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286798#issuecomment-1932555950
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure what's going on.
When I try to build this PR as is, I get:
```
error: build of '/nix/store/rhvcnixr5f4sbm684bzy12d3pcsjn8zg-ir.lv2-0-unstable-2018-06-21.drv' on 'ssh://nixBuild@builder' failed: builder for '/nix/store/rhvcnixr5f4sbm684bzy12d3pcsjn8zg-ir.lv2-0-unstable-2018-06-21.drv' failed with exit code 2;
       last 10 log lines:
       >                  from /nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include/glib-2.0/gobject/gbinding.h:30:
       > /nix/store/vdaqdd9l32mnpxlv645y4sjslm82yv9x-glib-2.78.3-dev/include/glib-2.0/glib/gtypes.h:578:26: note: declared here
       >   578 | typedef struct _GTimeVal GTimeVal GLIB_DEPRECATED_TYPE_IN_2_62_FOR(GDateTime);
       >       |                          ^~~~~~~~
       > ir_gui.cc:1659:21: error: invalid conversion from 'void* (*)(const _LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*)' {aka 'void* (*)(const _LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)'} to 'void* (*)(const LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*)' {aka 'void* (*)(const LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)'} [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
       >  1659 |         {IR_UI_URI, instantiate, cleanup, port_event, NULL}
       >       |                     ^~~~~~~~~~~
       >       |                     |
       >       |                     void* (*)(const _LV2UI_Descriptor*, const char*, const char*, LV2UI_Write_Function, LV2UI_Controller, void**, const LV2_Feature* const*) {aka void* (*)(const _LV2UI_Descriptor*, const char*, const char*, void (*)(void*, unsigned int, unsigned int, unsigned int, const void*), void*, void**, const LV2_Feature* const*)}
       > make: *** [Makefile:43: ir_gui.o] Error 1
```
       
I'm pretty sure it built without issues before.
