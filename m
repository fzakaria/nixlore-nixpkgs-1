From: "thuvasooriya" <thuvasooriya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripes: 2.2.6-unstable-2024-04-02 -> 2.2.6-unstable-2024-04-04
Date: Sun, 29 Dec 2024 00:15:55 +0000
Message-ID: <302622.c2564564756@nixpkgs.nixlore.dev>
In-Reply-To: <302622@nixpkgs.nixlore.dev>
References: <302622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302622#issuecomment-2564564756
X-GitHub-Login: thuvasooriya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

not sure if this is the place to mention this @wineee @wegank 
but seems like either this is not in the binary cache or failing to build on darwin due to some recent update.
```
error: builder for '/nix/store/jpabpi6ld7chpshbv9xiiba3564kvmhx-ripes-2.2.6-unstable-2024-04-04.drv' failed with exit code 2;
       last 25 log lines:
       > /tmp/nix-build-ripes-2.2.6-unstable-2024-04-04.drv-0/source/external/VSRTL/external/Signals/Delegate.h:805:15: warning: unused typedef 'ERROR_CantUseEvilMethod' [-Wunused-local-typedef]
       >   805 |                 typedef int ERROR_CantUseEvilMethod[sizeof(GenericClass *)==sizeof(function_to_bind) ? 1 : -1];
       >       |                             ^
       > /tmp/nix-build-ripes-2.2.6-unstable-2024-04-04.drv-0/source/external/VSRTL/external/Signals/Delegate.h:820:15: warning: unused typedef 'ERROR_CantUseEvilMethod' [-Wunused-local-typedef]
       >   820 |                 typedef int ERROR_CantUseEvilMethod[sizeof(UnvoidStaticFuncPtr)==sizeof(this) ? 1 : -1];
       >       |                             ^
       > 8 warnings generated.
       > /tmp/nix-build-ripes-2.2.6-unstable-2024-04-04.drv-0/source/external/VSRTL/external/Signals/Delegate.h:202:14: warning: unused typedef 'ERROR_CantUseHorrible_cast' [-Wunused-local-typedef]
       >   202 |         typedef int ERROR_CantUseHorrible_cast[sizeof(InputClass)==sizeof(u)
       >       |                     ^
       > /tmp/nix-build-ripes-2.2.6-unstable-2024-04-04.drv-0/source/external/VSRTL/external/Signals/Delegate.h:319:16: warning: unused typedef 'ERROR_Unsupported_member_function_pointer_on_this_compiler' [-Wunused-local-typedef]
       >   319 |                 typedef char ERROR_Unsupported_member_function_pointer_on_this_compiler[N-100];
       >       |                              ^
       > /tmp/nix-build-ripes-2.2.6-unstable-2024-04-04.drv-0/source/external/VSRTL/external/Signals/Delegate.h:805:15: warning: unused typedef 'ERROR_CantUseEvilMethod' [-Wunused-local-typedef]
       >   805 |                 typedef int ERROR_CantUseEvilMethod[sizeof(GenericClass *)==sizeof(function_to_bind) ? 1 : -1];
       >       |                             ^
       > /tmp/nix-build-ripes-2.2.6-unstable-2024-04-04.drv-0/source/external/VSRTL/external/Signals/Delegate.h:820:15: warning: unused typedef 'ERROR_CantUseEvilMethod' [-Wunused-local-typedef]
       >   820 |                 typedef int ERROR_CantUseEvilMethod[sizeof(UnvoidStaticFuncPtr)==sizeof(this) ? 1 : -1];
       >       |                             ^
       > make[1]: *** [CMakeFiles/Makefile2:990: external/VSRTL/graphics/CMakeFiles/vsrtl_gfx_lib.dir/all] Error 2
       > make[1]: *** Waiting for unfinished jobs....
       > 8 warnings generated.
       > [ 57%] Linking CXX static library libassembler_lib.a
       > [ 57%] Built target assembler_lib
       > make: *** [Makefile:136: all] Error 2
       For full logs, run 'nix log /nix/store/jpabpi6ld7chpshbv9xiiba3564kvmhx-ripes-2.2.6-unstable-2024-04-04.drv'.
```
I might be doing something totally wrong so please let me know.
