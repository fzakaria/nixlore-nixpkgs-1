From: "returnofblank" <returnofblank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vinegar
Date: Sat, 30 Mar 2024 15:54:41 +0000
Message-ID: <292696.c2028165529@nixpkgs.nixlore.dev>
In-Reply-To: <292696@nixpkgs.nixlore.dev>
References: <292696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292696#issuecomment-2028165529
X-GitHub-Login: returnofblank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm same is happening here, using nixpkgs-unstable
```
building the system configuration...
trace: warning: `overrideScope'` (from `lib.makeScope`) has been renamed to `overrideScope`.
trace: warning: `overrideScope'` (from `lib.makeScope`) has been renamed to `overrideScope`.
error: builder for '/nix/store/gi5dg85cvp8cn2lm57kiw7kb4i4fypiq-wine64-staging-9.5.drv' failed with exit code 1;
       last 10 log lines:
       > Hunk #9 succeeded at 2828 with fuzz 1 (offset 262 lines).
       > Hunk #10 succeeded at 2893 (offset 264 lines).
       > Hunk #11 succeeded at 2912 (offset 264 lines).
       > Hunk #12 succeeded at 3030 (offset 271 lines).
       > Hunk #13 succeeded at 3057 with fuzz 1 (offset 277 lines).
       > Hunk #14 succeeded at 3075 (offset 277 lines).
       > Hunk #15 succeeded at 3148 (offset 277 lines).
       > Hunk #16 succeeded at 3196 (offset 277 lines).
       > Hunk #17 succeeded at 3220 (offset 277 lines).
       > Hunk #18 succeeded at 3228 (offset 277 lines).
       For full logs, run 'nix log /nix/store/gi5dg85cvp8cn2lm57kiw7kb4i4fypiq-wine64-staging-9.5.drv'.
error: 1 dependencies of derivation '/nix/store/qf4zhwng0brnacvfza7vxnyv03fj1cmf-vinegar-1.7.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vzgl2rhfngqqhc920rwyyi6l1rlcdqx8-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z7645p8331kjdqv1ibg9a4y7p7q4shv5-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qz7jnxslxps18mvn9sbyl0lnqg8r6xgn-nixos-system-hal-9000-24.05.20240329.d8fe5e6.drv' failed to build
```
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/0hmmqib9dvb21cpclmb1lbslmyav1l76-wine-9.5.tar.xz
source root is wine-9.5
setting SOURCE_DATE_EPOCH to timestamp 1711142881 of file wine-9.5/tools/wrc/wrctypes.h
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
patching script interpreter paths in tools
tools/buildimage: interpreter directive changed from "#! /usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
tools/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
tools/examine-relay: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/findfunc: interpreter directive changed from "#!/bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
tools/gitlab/build-clang: interpreter directive changed from "#!/bin/bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
tools/gitlab/build-linux: interpreter directive changed from "#!/bin/bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
tools/gitlab/build-mac: interpreter directive changed from "#!/bin/bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
tools/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
tools/make_announce: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/make_makefiles: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/make_requests: interpreter directive changed from "#! /usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/make_specfiles: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/make_unicode: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/runtest: interpreter directive changed from "#!/bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
tools/winapi/make_filter: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl"
tools/winapi/msvcmaker: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl"
tools/winapi/winapi_check: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl"
tools/winapi/winapi_extract: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl"
tools/winapi/winapi_test: interpreter directive changed from "#!/usr/bin/perl" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl"
tools/wineapploader.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
tools/winedump/function_grep.pl: interpreter directive changed from "#! /usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/winemaker/winemaker: interpreter directive changed from "#!/usr/bin/perl -w" to "/nix/store/qmmy3qvmd3xynlfii48fh9x5mada2qlx-perl-5.38.2/bin/perl -w"
tools/winewrapper: interpreter directive changed from "#!/bin/sh" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/sh"
patching script interpreter paths in ./patches/gitapply.sh
./patches/gitapply.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5lr5n3qa4day8l1ivbwlcby2nknczqkq-bash-5.2p26/bin/bash"
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0001-include-Check-element-type-in-CONTAINING_RECORD-and-.patch
patching include/wine/list.h
patching include/wine/rbtree.h
patching include/winnt.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0002-combase-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/combase/string.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0003-d2d1-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/d2d1/bitmap.c
patching dlls/d2d1/brush.c
patching dlls/d2d1/d2d1_private.h
patching dlls/d2d1/dc_render_target.c
patching dlls/d2d1/geometry.c
patching dlls/d2d1/hwnd_render_target.c
patching dlls/d2d1/state_block.c
patching dlls/d2d1/stroke.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0004-d3d8-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/d3d8/texture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0005-d3d9-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/d3d9/texture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0006-d3d10-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/d3d10/effect.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0007-d3d11-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/d3d11/view.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0008-ddraw-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/ddraw/viewport.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0009-dwrite-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/dwrite/font.c
patching dlls/dwrite/format.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0010-dxgi-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/dxgi/output.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0011-msctf-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/msctf/range.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0012-msxml3-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/msxml3/schema.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0013-ntdll-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0014-oleaut32-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/oleaut32/oleaut.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0015-rpcrt4-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/rpcrt4/ndr_marshall.c
patching dlls/rpcrt4/ndr_typelib.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0016-vbscript-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/vbscript/vbdisp.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0017-wbemdisp-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/wbemdisp/locator.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0018-windowscodecs-Avoid-implicit-cast-of-interface-point.patch
patching dlls/windowscodecs/info.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Compiler_Warnings/0019-wsdapi-Avoid-implicit-cast-of-interface-pointer.patch
patching dlls/wsdapi/msgparams.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Pipelight/0001-winex11-Implement-X11DRV_FLUSH_GDI_DISPLAY-ExtEscape-c.patch
patching dlls/winex11.drv/init.c
patching dlls/winex11.drv/x11drv.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Pipelight/0002-user32-Decrease-minimum-SetTimer-interval-to-5-ms.patch
patching dlls/win32u/message.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Pipelight/0004-winex11.drv-Indicate-direct-rendering-through-OpenGL.patch
patching dlls/winex11.drv/opengl.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Staging/0001-ntdll-Print-a-warning-message-specifying-the-wine-st.patch
patching dlls/ntdll/loader.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/Staging/0002-winelib-Append-Staging-at-the-end-of-the-version-s.patch
patching configure.ac
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/advapi32-LsaLookupPrivilegeName/0001-advapi32-Fix-error-code-when-calling-LsaOpenPolicy-f.patch
patching dlls/advapi32/lsa.c
patching dlls/advapi32/tests/lsa.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/cmd-launch-association/0001-cmd-Support-for-launching-programs-based-on-file-ass.patch
patching programs/cmd/wcmdmain.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/cmd-launch-association/0002-cmd-ftype-failed-to-clear-file-associations.patch
patching programs/cmd/builtins.c
patching programs/cmd/tests/test_builtins.cmd
patching programs/cmd/tests/test_builtins.cmd.exp
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/comctl32-rebar-capture/0001-comctl32-Fixed-rebar-behaviour-when-there-s-capture-.patch
patching dlls/comctl32/rebar.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/comctl32-version_6/0001-comctl32-Bump-version-to-6.0.patch
patching dlls/comctl32/comctl32.h
patching dlls/comctl32/comctl32.rc
patching include/commctrl.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/comdlg32-lpstrFileTitle/0001-comdlg32-Postpone-setting-ofn-lpstrFileTitle-to-work.patch
patching dlls/comdlg32/filedlg.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/crypt32-CMS_Certificates/0001-crypt32-Skip-unknown-item-when-decoding-a-CMS-certif.patch
patching dlls/crypt32/decode.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/cryptext-CryptExtOpenCER/0001-cryptext-Implement-CryptExtOpenCER.patch
patching configure
patching configure.ac
patching dlls/cryptext/Makefile.in
patching dlls/cryptext/cryptext.spec
patching dlls/cryptext/cryptext_main.c
patching dlls/cryptext/tests/Makefile.in
patching dlls/cryptext/tests/cryptext.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx11_43-D3DX11CreateTextureFromMemory/0001-d3dx11_43-Implement-D3DX11GetImageInfoFromMemory.patch
patching dlls/d3dx11_42/Makefile.in
patching dlls/d3dx11_43/Makefile.in
patching dlls/d3dx11_43/main.c
patching dlls/d3dx11_43/texture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx11_43-D3DX11CreateTextureFromMemory/0002-d3dx11_42-Implement-D3DX11CreateTextureFromMemory.patch
patching dlls/d3dx11_43/texture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx11_43-D3DX11CreateTextureFromMemory/0003-d3dx11_43-D3DX11GetImageInfoFromMemory-Only-use-fram.patch
patching dlls/d3dx11_43/texture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9-sprite-state/0001-d3dx9-Improve-handling-of-Sprite-render-states.patch
patching dlls/d3dx9_36/sprite.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36-BumpLuminance/0002-d3dx9_36-Add-format-description-for-X8L8V8U8-for-for.patch
patching dlls/d3dx9_36/util.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36-D3DXOptimizeVertices/0002-d3dx9_36-Add-semi-stub-for-D3DXOptimizeVertices.patch
patching dlls/d3dx9_24/d3dx9_24.spec
patching dlls/d3dx9_25/d3dx9_25.spec
patching dlls/d3dx9_26/d3dx9_26.spec
patching dlls/d3dx9_27/d3dx9_27.spec
patching dlls/d3dx9_28/d3dx9_28.spec
patching dlls/d3dx9_29/d3dx9_29.spec
patching dlls/d3dx9_30/d3dx9_30.spec
patching dlls/d3dx9_31/d3dx9_31.spec
patching dlls/d3dx9_32/d3dx9_32.spec
patching dlls/d3dx9_33/d3dx9_33.spec
patching dlls/d3dx9_34/d3dx9_34.spec
patching dlls/d3dx9_35/d3dx9_35.spec
patching dlls/d3dx9_36/d3dx9_36.spec
patching dlls/d3dx9_36/mesh.c
patching dlls/d3dx9_36/tests/mesh.c
patching dlls/d3dx9_37/d3dx9_37.spec
patching dlls/d3dx9_38/d3dx9_38.spec
patching dlls/d3dx9_39/d3dx9_39.spec
patching dlls/d3dx9_40/d3dx9_40.spec
patching dlls/d3dx9_41/d3dx9_41.spec
patching dlls/d3dx9_42/d3dx9_42.spec
patching dlls/d3dx9_43/d3dx9_43.spec
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36-D3DXStubs/0003-d3dx9-Implement-D3DXComputeTangent.patch
patching dlls/d3dx9_24/d3dx9_24.spec
patching dlls/d3dx9_25/d3dx9_25.spec
patching dlls/d3dx9_26/d3dx9_26.spec
patching dlls/d3dx9_27/d3dx9_27.spec
patching dlls/d3dx9_28/d3dx9_28.spec
patching dlls/d3dx9_29/d3dx9_29.spec
patching dlls/d3dx9_30/d3dx9_30.spec
patching dlls/d3dx9_31/d3dx9_31.spec
patching dlls/d3dx9_32/d3dx9_32.spec
patching dlls/d3dx9_33/d3dx9_33.spec
patching dlls/d3dx9_34/d3dx9_34.spec
patching dlls/d3dx9_35/d3dx9_35.spec
patching dlls/d3dx9_36/d3dx9_36.spec
patching dlls/d3dx9_36/mesh.c
patching dlls/d3dx9_37/d3dx9_37.spec
patching dlls/d3dx9_38/d3dx9_38.spec
patching dlls/d3dx9_39/d3dx9_39.spec
patching dlls/d3dx9_40/d3dx9_40.spec
patching dlls/d3dx9_41/d3dx9_41.spec
patching dlls/d3dx9_42/d3dx9_42.spec
patching dlls/d3dx9_43/d3dx9_43.spec
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36-DDS/0001-d3dx9_36-Add-support-for-FOURCC-surface-to-save_dds_.patch
patching dlls/d3dx9_36/surface.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36-DDS/0002-d3dx9_36-Improve-D3DXSaveTextureToFile-to-save-simpl.patch
patching dlls/d3dx9_36/d3dx9_private.h
patching dlls/d3dx9_36/surface.c
patching dlls/d3dx9_36/texture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36-Filter_Warnings/0001-d3dx9_36-Filter-out-D3DCompile-warning-messages-that.patch
patching dlls/d3dx9_36/shader.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36-UpdateSkinnedMesh/0001-d3dx9_36-Implement-ID3DXSkinInfoImpl_UpdateSkinnedMe.patch
patching dlls/d3dx9_36/skin.c
patching dlls/d3dx9_36/tests/mesh.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36_controller/0001-d3dx9-D3DXLoadMeshHierarchyFromXInMemory-return-defa.patch
patching dlls/d3dx9_36/mesh.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/d3dx9_36_controller/0003-d3dx9-HACK-D3DXIntersect-Assign-hit-to-FALSE.patch
patching dlls/d3dx9_36/mesh.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dbghelp-Debug_Symbols/0001-dbghelp-Always-check-for-debug-symbols-in-BINDIR.patch
patching dlls/dbghelp/Makefile.in
patching dlls/dbghelp/elf_module.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ddraw-Device_Caps/0002-ddraw-Set-dwZBufferBitDepth-in-ddraw7_GetCaps.patch
patching dlls/ddraw/ddraw.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ddraw-GetPickRecords/0001-ddraw-Implement-Pick-and-GetPickRecords.patch
patching dlls/ddraw/ddraw_private.h
patching dlls/ddraw/device.c
patching dlls/ddraw/executebuffer.c
patching dlls/ddraw/tests/ddraw1.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ddraw-IDirect3DTexture2_Load/0001-ddraw-Allow-size-and-format-conversions-in-IDirect3D.patch
patching dlls/ddraw/surface.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ddraw-IDirect3DTexture2_Load/0002-ddraw-tests-Add-more-tests-for-IDirect3DTexture2-Loa.patch
patching dlls/ddraw/tests/d3d.c
patching dlls/ddraw/tests/ddraw2.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ddraw-version-check/0001-ddraw-Return-correct-devices-based-off-requested-Dir.patch
patching dlls/ddraw/ddraw.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dinput-scancode/0001-dinput-Avoid-duplicated-objects-in-keyboard-devices.patch
patching dlls/dinput/keyboard.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dinput-scancode/0002-dinput-Enumerate-lower-keyboard-scancodes-values-fir.patch
patching dlls/dinput/keyboard.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-Fast_Mixer/0001-dsound-Add-a-linear-resampler-for-use-with-a-large-n.patch
patching dlls/dsound/dsound_main.c
patching dlls/dsound/dsound_private.h
patching dlls/dsound/mixer.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0001-dsound-Apply-filters-before-sound-is-multiplied-to-s.patch
patching dlls/dsound/dsound.c
patching dlls/dsound/dsound_private.h
patching dlls/dsound/mixer.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0002-dsound-Add-EAX-v1-constants-and-structs.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/dsound_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0003-dsound-Report-that-we-support-EAX-v1.patch
patching dlls/dsound/buffer.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0004-dsound-Add-EAX-propset-stubs.patch
patching dlls/dsound/Makefile.in
patching dlls/dsound/buffer.c
patching dlls/dsound/dsound_private.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0005-dsound-Add-EAX-presets.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0006-dsound-Support-getting-and-setting-EAX-properties.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/dsound_private.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0007-dsound-Support-getting-and-setting-EAX-buffer-proper.patch
patching dlls/dsound/buffer.c
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/dsound_private.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0008-dsound-Add-EAX-init-and-free-stubs.patch
patching dlls/dsound/buffer.c
patching dlls/dsound/dsound_private.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0009-dsound-Feed-data-through-EAX-function.patch
patching dlls/dsound/dsound_private.h
patching dlls/dsound/eax.c
patching dlls/dsound/mixer.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0010-dsound-Allocate-EAX-delay-lines.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0011-dsound-Add-EAX-VerbPass-stub.patch
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0012-dsound-Implement-EAX-lowpass-filter.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0013-dsound-Add-delay-line-EAX-functions.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0014-dsound-Implement-EAX-early-reflections.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0015-dsound-Implement-EAX-decorrelator.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0016-dsound-Implement-EAX-late-reverb.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0017-dsound-Implement-EAX-late-all-pass-filter.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0018-dsound-Various-improvements-to-EAX-support.patch
patching dlls/dsound/buffer.c
patching dlls/dsound/dsound.c
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/dsound_private.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0019-dsound-Allow-disabling-of-EAX-support-in-the-registr.patch
patching dlls/dsound/buffer.c
patching dlls/dsound/dsound_main.c
patching dlls/dsound/dsound_private.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0020-dsound-Add-stub-support-for-DSPROPSETID_EAX20_Listen.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0021-dsound-Add-stub-support-for-DSPROPSETID_EAX20_Buffer.patch
patching dlls/dsound/dsound_eax.h
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0022-dsound-Enable-EAX-by-default.patch
patching dlls/dsound/dsound_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/dsound-EAX/0023-dsound-Fake-success-for-EAX-Set-Buffer-ListenerPrope.patch
patching dlls/dsound/buffer.c
patching dlls/dsound/eax.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Realtime_Priority/0001-wineserver-Draft-to-implement-priority-levels-throug.patch
patching server/Makefile.in
patching server/main.c
patching server/scheduler.c
patching server/thread.c
patching server/thread.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Serial_Port_Detection/0001-ntdll-Do-a-device-check-before-returning-a-default-s.patch
patching dlls/mountmgr.sys/device.c
patching dlls/mountmgr.sys/unixlib.c
patching dlls/mountmgr.sys/unixlib.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0001-ntdll-Add-support-for-creating-reparse-points.patch
patching configure.ac
patching dlls/ntdll/Makefile.in
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
patching include/ddk/ntifs.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0002-ntdll-Add-support-for-reading-reparse-points.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0003-ntdll-Add-support-for-deleting-reparse-points.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0004-ntdll-Add-support-for-testing-for-reparse-points-wit.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0005-server-Implement-FILE_OPEN_REPARSE_POINT-option.patch
patching dlls/kernelbase/file.c
patching server/fd.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0006-kernelbase-Add-support-for-deleting-reparse-points-w.patch
patching dlls/kernelbase/file.c
patching dlls/ntdll/tests/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0007-kernelbase-Add-support-for-deleting-reparse-points-w.patch
patching dlls/kernelbase/file.c
patching dlls/ntdll/tests/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0008-ntdll-Add-tests-for-NT-symlink-reparse-points.patch
patching dlls/ntdll/tests/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0009-kernelbase-Add-support-for-moving-reparse-points-wit.patch
patching dlls/kernelbase/file.c
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
patching server/fd.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0010-kernelbase-Add-test-for-reparse-point-copy-behavior.patch
patching dlls/ntdll/tests/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0011-ntdll-Follow-reparse-points-during-path-resolution.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0012-kernel32-Advertise-reparse-point-support.patch
patching dlls/mountmgr.sys/device.c
patching dlls/mountmgr.sys/unixlib.c
patching dlls/mountmgr.sys/unixlib.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0013-ntdll-Allow-reparse-points-to-target-the-applicable-.patch
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0014-ntdll-Add-an-intermediary-prefix-symlink-in-reparse-.patch
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0015-ntdll-Always-report-symbolic-links-as-containing-zer.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0016-ntdll-Find-dangling-symlinks-quickly.patch
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0017-ntdll-Succeed-with-no-data-for-NtReadFile-on-reparse.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
patching server/file.c
patching server/protocol.def
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0018-ntdll-Add-support-for-FileAttributeTagInformation.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0019-kernel32-Implement-CreateSymbolicLink-A-W-with-ntdll.patch
patching dlls/kernel32/path.c
patching dlls/kernel32/tests/path.c
patching dlls/kernelbase/file.c
patching dlls/msvcp120/tests/msvcp120.c
patching dlls/msvcp140/tests/msvcp140.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0020-kernel32-Add-reparse-support-to-FindNextFile.patch
patching dlls/kernelbase/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0021-wcmd-Display-reparse-point-type-in-directory-listing.patch
patching programs/cmd/directory.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0022-wcmd-Show-reparse-point-target-in-directory-listing.patch
patching programs/cmd/directory.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0023-wcmd-Add-junction-point-support-to-mklink.patch
patching programs/cmd/builtins.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0024-ntdll-Add-support-for-creating-Unix-Linux-symlinks.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
patching include/winnt.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Junction_Points/0025-ntdll-Report-regular-Unix-symlinks-as-WSL-Linux-Unix.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-PeekMessage/0001-server-Fix-handling-of-GetMessage-after-previous-Pee.patch
patching dlls/user32/tests/msg.c
patching server/queue.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Signal_Thread/0001-server-Do-not-signal-thread-until-it-is-really-gone.patch
patching server/thread.c
patching server/thread.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0001-configure-Check-for-sys-eventfd.h-ppoll-and-shm_open.patch
patching configure.ac
patching include/config.h.in
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0002-server-Create-server-objects-for-eventfd-based-synch.patch
patching server/Makefile.in
patching server/esync.c
patching server/esync.h
patching server/main.c
patching server/protocol.def
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0003-ntdll-Create-eventfd-based-objects-for-semaphores.patch
patching dlls/ntdll/Makefile.in
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/loader.c
patching dlls/ntdll/unix/server.c
patching dlls/ntdll/unix/sync.c
patching server/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0004-ntdll-Implement-NtReleaseSemaphore.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0005-ntdll-Implement-NtClose.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/server.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0006-ntdll-Implement-NtWaitForMultipleObjects.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0007-ntdll-server-Implement-NtCreateEvent.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
patching server/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0008-ntdll-Implement-NtSetEvent.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0009-ntdll-Implement-NtResetEvent.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0010-ntdll-Implement-waiting-on-manual-reset-events.patch
patching dlls/ntdll/unix/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0011-server-Add-an-object-operation-to-grab-the-esync-fil.patch
patching server/async.c
patching server/atom.c
patching server/change.c
patching server/clipboard.c
patching server/completion.c
patching server/console.c
patching server/debugger.c
patching server/device.c
patching server/directory.c
patching server/esync.c
patching server/event.c
patching server/fd.c
patching server/file.c
patching server/handle.c
patching server/hook.c
patching server/mailslot.c
patching server/mapping.c
patching server/mutex.c
patching server/named_pipe.c
patching server/object.h
patching server/process.c
patching server/queue.c
patching server/registry.c
patching server/request.c
patching server/semaphore.c
patching server/serial.c
patching server/signal.c
patching server/sock.c
patching server/symlink.c
patching server/thread.c
patching server/timer.c
patching server/token.c
patching server/window.c
patching server/winstation.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0012-server-Add-a-request-to-get-the-eventfd-file-descrip.patch
patching server/esync.c
patching server/protocol.def
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0013-server-Create-eventfd-file-descriptors-for-process-o.patch
patching server/esync.c
patching server/esync.h
patching server/process.c
patching server/process.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0014-ntdll-server-Implement-waiting-on-server-bound-objec.patch
patching dlls/ntdll/unix/esync.c
patching server/esync.c
patching server/esync.h
patching server/thread.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0015-server-Create-eventfd-file-descriptors-for-event-obj.patch
patching server/esync.c
patching server/esync.h
patching server/event.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0016-server-Allow-re-setting-esync-events-on-the-server-s.patch
patching server/esync.c
patching server/esync.h
patching server/event.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0017-ntdll-Try-again-if-poll-returns-EINTR.patch
patching dlls/ntdll/unix/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0018-server-Create-eventfd-file-descriptors-for-thread-ob.patch
patching server/thread.c
patching server/thread.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0019-rpcrt4-Avoid-closing-the-server-thread-handle-while-.patch
patching dlls/rpcrt4/rpc_server.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0020-server-Create-eventfd-file-descriptors-for-message-q.patch
patching server/queue.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0021-server-ntdll-Implement-message-waits.patch
patching dlls/ntdll/unix/esync.c
patching server/protocol.def
patching server/queue.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0022-server-Create-eventfd-descriptors-for-device-manager.patch
patching server/device.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0023-ntdll-server-Implement-NtCreateMutant.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
patching server/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0024-ntdll-Implement-NtReleaseMutant.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0025-ntdll-Implement-waiting-on-mutexes.patch
patching dlls/ntdll/unix/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0026-ntdll-Implement-wait-all.patch
patching dlls/ntdll/unix/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0027-esync-Add-a-README.patch
patching README.esync
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0028-ntdll-Implement-NtSignalAndWaitForSingleObject.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0029-ntdll-Implement-NtOpenSemaphore.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
patching server/esync.c
patching server/protocol.def
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0030-ntdll-Implement-NtOpenEvent.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0031-ntdll-Implement-NtOpenMutant.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0032-server-Implement-esync_map_access.patch
patching server/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0033-server-Implement-NtDuplicateObject.patch
patching server/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0034-server-Create-eventfd-descriptors-for-timers.patch
patching server/timer.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0035-ntdll-server-Implement-alertable-waits.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/unix_private.h
patching dlls/ntdll/unix/virtual.c
patching server/esync.c
patching server/esync.h
patching server/protocol.def
patching server/thread.c
patching server/thread.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0036-esync-Update-README.patch
patching README.esync
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0037-kernel32-tests-Mark-some-existing-tests-as-failing-u.patch
patching dlls/kernel32/tests/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0038-kernel32-tests-Add-some-semaphore-tests.patch
patching dlls/kernel32/tests/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0039-kernel32-tests-Add-some-event-tests.patch
patching dlls/kernel32/tests/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0040-kernel32-tests-Add-some-mutex-tests.patch
patching dlls/kernel32/tests/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0041-kernel32-tests-Add-some-tests-for-wait-timeouts.patch
patching dlls/kernel32/tests/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0042-kernel32-tests-Zigzag-test.patch
patching dlls/kernel32/tests/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0043-ntdll-Implement-NtQuerySemaphore.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0044-ntdll-Implement-NtQueryEvent.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0045-ntdll-Implement-NtQueryMutant.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0046-server-Create-eventfd-descriptors-for-pseudo-fd-obje.patch
patching server/fd.c
patching server/file.h
patching server/named_pipe.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0047-esync-Update-README.patch
patching README.esync
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0048-esync-Add-note-about-file-limits-not-being-raised-wh.patch
patching README.esync
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0049-ntdll-Try-to-avoid-poll-for-uncontended-objects.patch
patching dlls/ntdll/unix/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0050-ntdll-server-Try-to-avoid-poll-for-signaled-events.patch
patching dlls/ntdll/unix/esync.c
patching server/esync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0051-esync-Update-README.patch
patching README.esync
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0052-ntdll-Implement-NtPulseEvent.patch
patching dlls/ntdll/unix/esync.c
patching dlls/ntdll/unix/esync.h
patching dlls/ntdll/unix/sync.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0053-esync-Update-README.patch
patching README.esync
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0054-server-Create-esync-file-descriptors-for-true-file-o.patch
patching server/change.c
patching server/fd.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0055-ntdll-server-Abandon-esync-mutexes-on-thread-exit.patch
patching dlls/ntdll/unix/esync.c
patching server/esync.c
patching server/esync.h
patching server/thread.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/eventfd_synchronization/0056-server-Create-esync-file-descriptors-for-console-ser.patch
patching server/console.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/explorer-Video_Registry_Key/0001-explorer-Create-CurrentControlSet-Control-Video-regi.patch
patching dlls/advapi32/tests/registry.c
patching programs/explorer/desktop.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winedevice-Default_Drivers/0001-win32k.sys-Add-stub-driver.patch
patching configure.ac
patching dlls/win32k.sys/Makefile.in
patching dlls/win32k.sys/main.c
patching dlls/win32k.sys/win32k.sys.spec
patching loader/wine.inf.in
patching tools/make_specfiles
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winedevice-Default_Drivers/0002-dxgkrnl.sys-Add-stub-driver.patch
patching configure.ac
patching dlls/dxgkrnl.sys/Makefile.in
patching dlls/dxgkrnl.sys/dxgkrnl.sys.spec
patching dlls/dxgkrnl.sys/main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winedevice-Default_Drivers/0003-dxgmms1.sys-Add-stub-driver.patch
patching configure.ac
patching dlls/dxgmms1.sys/Makefile.in
patching dlls/dxgmms1.sys/dxgmms1.sys.spec
patching dlls/dxgmms1.sys/main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winedevice-Default_Drivers/0004-programs-winedevice-Load-some-common-drivers-and-fix.patch
patching dlls/ntoskrnl.exe/tests/driver.c
patching programs/winedevice/device.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fltmgr.sys-FltBuildDefaultSecurityDescriptor/0001-fltmgr.sys-Implement-FltBuildDefaultSecurityDescript.patch
patching dlls/fltmgr.sys/Makefile.in
patching dlls/fltmgr.sys/fltmgr.sys.spec
patching dlls/fltmgr.sys/main.c
patching include/ddk/fltkernel.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fltmgr.sys-FltBuildDefaultSecurityDescriptor/0002-fltmgr.sys-Create-import-library.patch
patching dlls/fltmgr.sys/Makefile.in
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fltmgr.sys-FltBuildDefaultSecurityDescriptor/0003-ntoskrnl.exe-Add-FltBuildDefaultSecurityDescriptor-t.patch
patching dlls/ntoskrnl.exe/tests/Makefile.in
patching dlls/ntoskrnl.exe/tests/driver.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fonts-Missing_Fonts/0001-fonts-Add-Liberation-Sans-as-an-Arial-replacement.patch
patching fonts/Makefile.in
patching fonts/arial.sfd
patching fonts/arial.ttf
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fonts-Missing_Fonts/0002-fonts-Add-Liberation-Serif-as-an-Times-New-Roman-rep.patch
patching fonts/Makefile.in
patching fonts/times.sfd
patching fonts/times.ttf
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fonts-Missing_Fonts/0003-fonts-Add-Liberation-Mono-as-an-Courier-New-replacem.patch
patching fonts/Makefile.in
patching fonts/cour.sfd
patching fonts/cour.ttf
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fonts-Missing_Fonts/0004-fonts-Add-WenQuanYi-Micro-Hei-as-a-Microsoft-Yahei-r.patch
patching fonts/Makefile.in
patching fonts/msyh.sfd
patching fonts/msyh.ttf
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/fonts-Missing_Fonts/0005-Add-licenses-for-fonts-as-separate-files.patch
patching COPYING.arial
patching COPYING.cour
patching COPYING.msyh
patching COPYING.times
patching LICENSE
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/gdi32-rotation/0001-gdi32-fix-for-rotated-Arc-ArcTo-Chord-and-Pie-drawin.patch
patching dlls/win32u/dibdrv/graphics.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/gdi32-rotation/0002-gdi32-fix-for-rotated-ellipse.patch
patching dlls/win32u/dibdrv/graphics.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/gdiplus-Performance-Improvements/0003-gdiplus-Remove-ceilf-floorf-calls-from-bilinear-scal.patch
patching dlls/gdiplus/graphics.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/gdiplus-Performance-Improvements/0004-gdiplus-Prefer-using-pre-multiplied-ARGB-data-in-the.patch
patching dlls/gdiplus/graphics.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/inseng-Implementation/0001-inseng-Implement-CIF-reader-and-download-functions.patch
patching dlls/inseng/Makefile.in
patching dlls/inseng/icif.c
patching dlls/inseng/inf.c
patching dlls/inseng/inseng.spec
patching dlls/inseng/inseng_main.c
patching dlls/inseng/inseng_private.h
patching include/inseng.idl
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/kernel32-CopyFileEx/0001-kernel32-Add-support-for-progress-callback-in-CopyFi.patch
patching dlls/kernel32/tests/file.c
patching dlls/kernelbase/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/kernel32-Debugger/0001-kernel32-Always-start-debugger-on-WinSta0.patch
patching dlls/kernelbase/debug.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/krnl386.exe16-GDT_LDT_Emulation/0001-krnl386.exe16-Emulate-GDT-and-LDT-access.patch
patching dlls/krnl386.exe16/instr.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/loader-KeyboardLayouts/0001-loader-Add-Keyboard-Layouts-registry-enteries.patch
patching loader/wine.inf.in
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/loader-KeyboardLayouts/0002-user32-Improve-GetKeyboardLayoutList.patch
patching dlls/user32/input.c
patching dlls/user32/tests/input.c
patching dlls/win32u/input.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/mmsystem.dll16-MIDIHDR_Refcount/0001-mmsystem.dll16-Refcount-midihdr-to-work-around-buggy.patch
patching dlls/mmsystem.dll16/message16.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/mmsystem.dll16-MIDIHDR_Refcount/0002-mmsystem.dll16-Translate-MidiIn-messages.patch
patching dlls/mmsystem.dll16/message16.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/mountmgr-DosDevices/0001-mountmgr.sys-Write-usable-device-paths-into-HKLM-SYS.patch
patching dlls/mountmgr.sys/device.c
patching dlls/mountmgr.sys/mountmgr.c
patching dlls/mountmgr.sys/mountmgr.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/mshtml-TranslateAccelerator/0001-mshtml-Improve-IOleInPlaceActiveObject-TranslateAcce.patch
patching dlls/mshtml/oleobj.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msi-cabinet/0001-msi-Only-process-cabinet-files-if-it-exists.patch
patching dlls/msi/files.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-FreeThreadedXMLHTTP60/0001-include-Remove-interfaces-already-define-in-msxml6.i.patch
patching dlls/msxml3/factory.c
patching dlls/msxml3/tests/saxreader.c
patching dlls/msxml3/tests/schema.c
patching dlls/msxml3/uuid.c
patching include/msxml2.idl
patching include/msxml6.idl
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-FreeThreadedXMLHTTP60/0002-msxml3-Implement-FreeThreadedXMLHTTP60.patch
patching dlls/msxml3/Makefile.in
patching dlls/msxml3/factory.c
patching dlls/msxml3/httprequest.c
patching dlls/msxml3/msxml_private.h
patching dlls/msxml3/tests/httpreq.c
patching dlls/msxml3/tests/schema.c
patching dlls/msxml3/uuid.c
patching include/msxml6.idl
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-FreeThreadedXMLHTTP60/0003-msxml3-Implement-IXMLHTTPRequest3-SetProperty.patch
patching dlls/msxml3/httprequest.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-FreeThreadedXMLHTTP60/0004-msxml3-Correct-xml_http_request_2_GetResponseHeader.patch
patching dlls/msxml3/httprequest.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-FreeThreadedXMLHTTP60/0005-msxml3-Treat-body-as-data-array-in-xml_http_request_.patch
patching dlls/msxml3/httprequest.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-FreeThreadedXMLHTTP60/0006-msxml3-Try-to-get-body-size-from-stream-in-xml_http_.patch
patching dlls/msxml3/httprequest.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-FreeThreadedXMLHTTP60/0007-msxml3-Don-t-fail-xml_http_request_2_IRtwqAsyncCallb.patch
patching dlls/msxml3/httprequest.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/msxml3-write_out_doc/0001-msxml3-Write-to-DOMDocument-mxwriter-destination-in-.patch
patching dlls/msxml3/mxwriter.c
patching dlls/msxml3/tests/saxreader.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-APC_Performance/0001-ntdll-Reuse-old-async-fileio-structures-if-possible.patch
patching dlls/ntdll/unix/file.c
patching dlls/ntdll/unix/unix_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-CriticalSection/0002-ntdll-Add-inline-versions-of-RtlEnterCriticalSection.patch
patching dlls/ntdll/ntdll_misc.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-CriticalSection/0003-ntdll-Use-fast-CS-functions-for-heap-locking.patch
patching dlls/ntdll/heap.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-CriticalSection/0004-ntdll-Use-fast-CS-functions-for-threadpool-locking.patch
patching dlls/ntdll/threadpool.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Exception/0002-ntdll-OutputDebugString-should-throw-the-exception-a.patch
patching dlls/kernelbase/debug.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-ForceBottomUpAlloc/0001-ntdll-Increase-step-after-failed-map-attempt-in-try_.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-ForceBottomUpAlloc/0002-ntdll-Increase-free-ranges-view-block-size-on-64-bit.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-ForceBottomUpAlloc/0003-ntdll-Force-virtual-memory-allocation-order.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-ForceBottomUpAlloc/0004-ntdll-Exclude-natively-mapped-areas-from-free-areas-.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-HashLinks/0001-ntdll-Implement-HashLinks-field-in-LDR-module-data.patch
patching dlls/kernel32/tests/loader.c
patching dlls/ntdll/loader.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-HashLinks/0002-ntdll-Use-HashLinks-when-searching-for-a-dll-using-t.patch
patching dlls/ntdll/loader.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Hide_Wine_Exports/0001-ntdll-Add-support-for-hiding-wine-version-informatio.patch
patching dlls/ntdll/loader.c
patching dlls/ntdll/ntdll_misc.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-NtDevicePath/0001-ntdll-Implement-opening-files-through-nt-device-path.patch
patching dlls/ntdll/tests/file.c
patching dlls/ntdll/unix/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-NtSetLdtEntries/0001-ntdll-Implement-NtSetLdtEntries.patch
patching dlls/kernel32/tests/thread.c
patching dlls/ntdll/unix/signal_i386.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-NtSetLdtEntries/0002-libs-wine-Allow-to-modify-reserved-LDT-entries.patch
patching dlls/kernel32/tests/thread.c
patching dlls/ntdll/unix/signal_i386.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-ProcessQuotaLimits/0001-ntdll-Add-fake-data-implementation-for-ProcessQuotaL.patch
patching dlls/ntdll/unix/process.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-RtlQueryPackageIdentity/0003-ntdll-tests-Add-basic-tests-for-RtlQueryPackageIdent.patch
patching dlls/ntdll/tests/Makefile.in
patching dlls/ntdll/tests/rtl.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-Syscall_Emulation/0001-ntdll-Support-x86_64-syscall-emulation.patch
patching configure.ac
patching dlls/ntdll/unix/signal_x86_64.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0001-ntdll-Trigger-write-watches-before-passing-userdata-.patch
patching dlls/ntdll/unix/server.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0002-ntdll-Trigger-write-watches-on-the-info-pointer-in-S.patch
patching dlls/ntdll/unix/system.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0003-ntdll-Setup-a-temporary-signal-handler-during-proces.patch
patching dlls/ntdll/unix/loader.c
patching dlls/ntdll/unix/signal_arm.c
patching dlls/ntdll/unix/signal_arm64.c
patching dlls/ntdll/unix/signal_i386.c
patching dlls/ntdll/unix/signal_x86_64.c
patching dlls/ntdll/unix/unix_private.h
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0004-ntdll-Properly-handle-PAGE_WRITECOPY-protection.-try.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0005-ntdll-Track-if-a-WRITECOPY-page-has-been-modified.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0006-ntdll-Support-WRITECOPY-on-x64.patch
patching dlls/ntdll/unix/signal_x86_64.c
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0007-ntdll-Report-unmodified-WRITECOPY-pages-as-shared.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0008-ntdll-Fallback-to-copy-pages-for-WRITECOPY.patch
patching dlls/ntdll/unix/virtual.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-WRITECOPY/0009-kernel32-tests-psapi-tests-Update-tests.patch
patching dlls/kernel32/tests/virtual.c
patching dlls/psapi/tests/psapi_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll-ext4-case-folder/0002-ntdll-server-Mark-drive_c-as-case-insensitive-when-c.patch
patching dlls/ntdll/unix/server.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll_reg_flush/0001-ntdll-Reimplement-NtSaveKey-on-the-client-side.patch
patching dlls/ntdll/unix/registry.c
patching server/protocol.def
patching server/registry.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll_reg_flush/0002-ntdll-Implement-NtFlushKey.patch
patching dlls/ntdll/unix/registry.c
patching server/protocol.def
patching server/registry.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/ntdll_reg_flush/0003-mountmgr.sys-Perform-periodic-registry-flush-instead.patch
patching dlls/mountmgr.sys/mountmgr.c
patching server/registry.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0001-odbc32-Remove-unixODBC-support.patch
patching configure.ac
patching dlls/odbc32/Makefile.in
patching dlls/odbc32/proxyodbc.c
patching /dev/null
patching /dev/null
patching include/config.h.in
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0002-odbc32-Implement-SQLAllocEnv-SQLFreeEnv.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0003-odbc32-Support-SQL_ATTR_CONNECTION_POOLING-in-SQLGet.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0004-odbc32-Add-initial-tests.patch
patching configure
patching configure.ac
patching dlls/odbc32/tests/Makefile.in
patching dlls/odbc32/tests/connection.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0005-odbc32-Implement-SQLAllocConnect.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0006-odbc32-SQLGetInfo-W-support-InfoType-SQL_ODBC_VER.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0007-odbc32-Support-SQL_ATTR_LOGIN_TIMEOUT-in-SQLSetConne.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0008-odbc32-Implement-SQLDriverConnectW.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0009-odbc32-Foward-SQLGetInfo-W-requests-onto-the-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0010-odbc32-Foward-SQLSetConnectAttr-requets-onto-the-dri.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0011-odbc32-Forward-SQLGetFunctions-requets-onto-the-driv.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0012-odbc32-Forward-SQLGetConnectAttr-W-requets-onto-the-.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0013-odbc32-Foward-SQLDisconnect-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0014-odbc32-Implement-SQLAllocStmt.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0015-odbc32-Forward-SQLSetStmtAttr-W-request-to-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0016-odbc32-Forward-SQLParamOptions-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0017-odbc32-Forward-SQLExecDirect-W-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0018-odbc32-Forward-SQLGetStmtAttr-W-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0019-odbc32-Forward-SQLRowCount-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0020-odbc32-Forward-SQLNumResultCols-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0021-odbc32-Forward-SQLMoreResults-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0022-odbc32-Forward-SQLDescribeCol-w-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0023-odbc32-Forward-SQLColAttributes-W-request-onto-drive.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0024-odbc32-Forward-SQLNativeSql-W-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0025-odbc32-Forward-SQLPrepare-W-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0026-odbc32-Implement-SQLFreeStmt.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0027-odbc32-Forward-SQLBindCol-requets-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0028-odbc32-Forward-SQLExtendedFetch-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0029-odbc32-Forward-SQLExecute-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0030-odbc32-Forward-SQLGetDiagField-W-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0031-odbc32-SQLGetStmtAttr-store-some-driver-HDESC-values.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0032-odbc32-Forward-SQLSetDescFieldW-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0033-odbc32-Forward-SQLGetData-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0034-odbc32-Forward-SQLGetTypeInfo-W-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0035-odbc32-Forward-SQLBindParameter-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0036-odbc32-Forward-SQLTransact-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0037-odbc32-Forward-SQLGetDiagRecW-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0038-odbc32-SQLGetEnvAttr-Support-SQL_ATTR_ODBC_VERSION-a.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0039-odbc32-Pass-ODBC-version-when-creating-driver-enviro.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0040-odbc32-SQLBindCol-convert-to-ODBC2-types-if-required.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0041-odbc32-Implement-SQLAllocHandle.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0042-odbc32-Forward-SQLConnectW-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0043-odbc32-Forward-SQLColAttribute-W-request-onto-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0044-odbc32-Forward-SQLGetDiagRec-request-to-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0045-odbc32-Forward-SQLPrimaryKeysW-request-to-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/odbc-remove-unixodbc/0046-odbc32-Forward-SQLStatisticsW-request-to-driver.patch
patching dlls/odbc32/proxyodbc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-CreateTypeLib/0001-oleaut32-Implement-semi-stub-for-CreateTypeLib.patch
patching dlls/oleaut32/typelib.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-Load_Save_EMF/0001-oleaut32-tests-Add-some-tests-for-loading-and-saving.patch
patching dlls/oleaut32/tests/olepicture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-Load_Save_EMF/0002-oleaut32-Add-support-for-loading-and-saving-EMF-to-I.patch
patching dlls/oleaut32/olepicture.c
patching dlls/oleaut32/tests/olepicture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-OLEPictureImpl_SaveAsFile/0002-oleaut32-Implement-a-better-stub-for-IPicture-SaveAs.patch
patching dlls/oleaut32/olepicture.c
patching dlls/oleaut32/tests/olepicture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-OLEPictureImpl_SaveAsFile/0003-oleaut32-Implement-SaveAsFile-for-PICTYPE_ENHMETAFIL.patch
patching dlls/oleaut32/olepicture.c
patching dlls/oleaut32/tests/olepicture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-OleLoadPicture/0001-oleaut32-OleLoadPicture-should-create-a-DIB-section-.patch
patching dlls/oleaut32/olepicture.c
patching dlls/oleaut32/tests/olepicture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-OleLoadPicture/0002-oleaut32-Make-OleLoadPicture-load-DIBs-using-WIC-dec.patch
patching dlls/oleaut32/olepicture.c
patching dlls/oleaut32/tests/olepicture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/oleaut32-default-pic-size/0001-oleaut32-preferentially-load-icons-having-the-desire.patch
patching dlls/oleaut32/olepicture.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/packager-DllMain/0001-packager-Prefer-native-version.patch
patching dlls/packager/Makefile.in
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/riched20-IText_Interface/0003-riched20-Stub-for-ITextPara-interface-and-implement-.patch
patching dlls/riched20/richole.c
patching dlls/riched20/tests/richole.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/sapi-ISpObjectToken-CreateInstance/0004-sapi-ISpObjectToken-CreateInstance-support-ISpAudio.patch
patching dlls/sapi/token.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0001-scrrun-Implement-MoveFolder.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0002-scrrun-Check-for-null-and-empty-arguments-in-MoveFol.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0003-scrrun-Test-MoveFolder-with-already-existing-destina.patch
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0004-scrrun-Check-for-non-existant-source-in-MoveFolder.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0005-scrrun-Check-that-source-is-directory-in-MoveFolder.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0006-scrrun-Move-source-dir-into-destination-dir-if-desti.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0007-scrrun-Support-wildcards-in-MoveFolder.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0008-scrrun-Move-directories-only-in-MoveFolder.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0009-scrrun-return-path-not-found-error-if-source-ends-wi.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/scrrun_move_folder/0010-scrrun-Return-path-not-found-error-if-no-folders-wer.patch
patching dlls/scrrun/filesystem.c
patching dlls/scrrun/tests/filesystem.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-File_Permissions/0004-advapi32-tests-Add-tests-for-ACL-inheritance-in-Crea.patch
patching dlls/advapi32/tests/security.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-File_Permissions/0005-advapi32-tests-Add-ACL-inheritance-tests-for-creatin.patch
patching dlls/advapi32/tests/security.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Stored_ACLs/0001-server-Unify-the-storage-of-security-attributes-for-.patch
patching dlls/xactengine3_7/xact_dll.c
patching server/change.c
patching server/file.c
patching server/file.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Stored_ACLs/0002-server-Unify-the-retrieval-of-security-attributes-fo.patch
patching server/change.c
patching server/file.c
patching server/file.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Stored_ACLs/0003-server-Add-a-helper-function-set_sd_from_token_inter.patch
patching server/object.c
patching server/object.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Stored_ACLs/0004-server-Temporarily-store-the-full-security-descripto.patch
patching dlls/advapi32/tests/security.c
patching server/change.c
patching server/file.c
patching server/file.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Stored_ACLs/0005-server-Store-file-security-attributes-with-extended-.patch
patching server/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Stored_ACLs/0006-server-Convert-return-of-file-security-masks-with-ge.patch
patching dlls/advapi32/tests/security.c
patching server/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/server-Stored_ACLs/0007-server-Retrieve-file-security-attributes-with-extend.patch
patching dlls/advapi32/tests/security.c
patching server/file.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/setupapi-DiskSpaceList/0001-setupapi-Rewrite-DiskSpaceList-logic-using-lists.patch
patching dlls/setupapi/diskspace.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/setupapi-DiskSpaceList/0002-setupapi-Implement-SetupAddToDiskSpaceList.patch
patching dlls/setupapi/diskspace.c
patching dlls/setupapi/tests/diskspace.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/setupapi-DiskSpaceList/0003-setupapi-Implement-SetupQueryDrivesInDiskSpaceList.patch
patching dlls/setupapi/diskspace.c
patching dlls/setupapi/stubs.c
patching dlls/setupapi/tests/diskspace.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/setupapi-DiskSpaceList/0004-setupapi-Ignore-deletion-of-added-files-in-SetupAddT.patch
patching dlls/setupapi/diskspace.c
patching dlls/setupapi/tests/diskspace.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/setupapi-DiskSpaceList/0005-setupapi-ImplementSetupAddSectionToDiskSpaceList.patch
patching dlls/setupapi/diskspace.c
patching dlls/setupapi/queue.c
patching dlls/setupapi/setupapi.spec
patching dlls/setupapi/setupapi_private.h
patching dlls/setupapi/tests/diskspace.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/setupapi-DiskSpaceList/0006-setupapi-Implement-SetupAddInstallSectionToDiskSpace.patch
patching dlls/setupapi/diskspace.c
patching dlls/setupapi/setupapi.spec
patching dlls/setupapi/tests/diskspace.c
patching include/setupapi.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/setupapi-DriverStoreFindDriverPackageW/0001-setupapi-Add-stub-for-DriverStoreFindDriverPackageW.patch
patching dlls/setupapi/query.c
patching dlls/setupapi/setupapi.spec
patching dlls/setupapi/tests/query.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shdocvw-ParseURLFromOutsideSource_Tests/0001-shdocvw-Check-precisely-ParseURLFromOutsideSourceX-r.patch
patching dlls/shdocvw/shdocvw_main.c
patching dlls/shdocvw/tests/shdocvw.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-Progress_Dialog/0001-shell32-Correct-indentation-in-shfileop.c.patch
patching dlls/shell32/shlfileop.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-Progress_Dialog/0002-shell32-Pass-FILE_INFORMATION-into-SHNotify-function.patch
patching dlls/shell32/shlfileop.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-Progress_Dialog/0003-shell32-Implement-file-operation-progress-dialog.patch
patching dlls/shell32/shell32.rc
patching dlls/shell32/shlfileop.c
patching dlls/shell32/shresdef.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-Progress_Dialog/0004-shell32-Show-animation-during-SHFileOperation.patch
patching dlls/shell32/shlfileop.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-ACE_Viewer/0002-shell32-Add-security-property-tab.patch
patching dlls/shell32/Makefile.in
patching dlls/shell32/shell32.rc
patching dlls/shell32/shlview_cmenu.c
patching dlls/shell32/shresdef.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-IconCache/0001-shell32-iconcache-Generate-icons-from-available-icons-.patch
patching dlls/shell32/iconcache.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-SFGAO_HASSUBFOLDER/0002-shell32-Set-SFGAO_HASSUBFOLDER-correctly-for-normal-.patch
patching dlls/shell32/shlfolder.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-SHGetStockIconInfo/0001-shell32-Improve-semi-stub-SHGetStockIconInfo-try-fin.patch
patching dlls/shell32/iconcache.c
patching dlls/shell32/tests/shelllink.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-Toolbar_Bitmaps/0001-shell32-Add-toolbar-bitmaps-compatible-with-IE6.patch
patching dlls/shell32/Makefile.in
patching dlls/shell32/resources/ietoolbar.bmp
patching dlls/shell32/resources/ietoolbar.svg
patching dlls/shell32/resources/ietoolbar_small.bmp
patching dlls/shell32/resources/ietoolbar_small.svg
patching dlls/shell32/shell32.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shell32-Toolbar_Bitmaps/0002-shell32-Add-more-Tango-icons-to-the-IE-toolbar.patch
patching dlls/shell32/resources/ietoolbar.bmp
patching dlls/shell32/resources/ietoolbar.svg
patching dlls/shell32/resources/ietoolbar_small.bmp
patching dlls/shell32/resources/ietoolbar_small.svg
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shlwapi-AssocGetPerceivedType/0001-shlwapi-tests-Add-tests-for-AssocGetPerceivedType.patch
patching dlls/shlwapi/assoc.c
patching dlls/shlwapi/tests/assoc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/shlwapi-AssocGetPerceivedType/0002-shlwapi-Implement-AssocGetPerceivedType.patch
patching dlls/shlwapi/assoc.c
patching dlls/shlwapi/tests/assoc.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/stdole32.idl-Typelib/0001-include-Make-stdole32.idl-a-public-component.patch
patching dlls/stdole32.tlb/std_ole_v1.idl
patching include/Makefile.in
patching include/stdole32.idl
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-DM_SETDEFID/0001-user32-Do-not-initialize-dialog-info-for-every-windo.patch
patching dlls/user32/defdlg.c
patching dlls/user32/dialog.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-DM_SETDEFID/0002-user32-Use-root-dialog-for-DM_SETDEFID-DM_GETDEFID-i.patch
patching dlls/user32/defdlg.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-DM_SETDEFID/0003-user32-tests-Add-a-bunch-of-tests-for-DM_SETDEFID-DM.patch
patching dlls/user32/tests/win.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-Dialog_Paint_Event/0001-user32-Call-UpdateWindow-during-DIALOG_CreateIndirec.patch
patching dlls/user32/dialog.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-DrawTextExW/0001-user32-Fix-handling-of-invert_y-in-DrawTextExW.patch
patching dlls/user32/text.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-FlashWindowEx/0001-user32-Improve-FlashWindowEx-message-and-return-valu.patch
patching dlls/user32/tests/win.c
patching dlls/win32u/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-Implement-CascadeWindows/0001-user32-Implement-CascadeWindows.patch
patching dlls/user32/mdi.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-Implement-CascadeWindows/0002-user32-Implement-TileWindows.patch
patching dlls/user32/mdi.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-LR_LOADFROMFILE/0001-user32-Add-a-workaround-for-Windows-3.1-apps-which-c.patch
patching dlls/user32/cursoricon.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-ListBox_Size/0001-user32-Fix-calculation-of-listbox-size-when-horizont.patch
patching dlls/user32/listbox.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-Mouse_Message_Hwnd/0001-user32-Try-harder-to-find-a-target-for-mouse-message.patch
patching dlls/win32u/message.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-Mouse_Message_Hwnd/0005-server-Add-support-for-a-layered-window-region.-v2.patch
patching dlls/winex11.drv/bitblt.c
patching server/protocol.def
patching server/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-Refresh_MDI_Menus/0001-user32-Refresh-MDI-menus-when-DefMDIChildProcW-WM_SE.patch
patching dlls/user32/mdi.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-ScrollWindowEx/0001-user32-Fix-return-value-of-ScrollWindowEx-for-invisi.patch
patching dlls/win32u/dce.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-_NET_ACTIVE_WINDOW/0001-winex11.drv-Add-support-for-_NET_ACTIVE_WINDOW.patch
patching dlls/win32u/driver.c
patching dlls/win32u/input.c
patching dlls/winex11.drv/event.c
patching dlls/winex11.drv/init.c
patching dlls/winex11.drv/window.c
patching dlls/winex11.drv/x11drv.h
patching dlls/winex11.drv/x11drv_main.c
patching include/wine/gdi_driver.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-_NET_ACTIVE_WINDOW/0002-user32-Before-asking-a-WM-to-activate-a-window-make-.patch
patching dlls/win32u/input.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-alttab-focus/0001-Send-WM_NCPOINTERUP-on-focus-regain.patch
patching dlls/win32u/input.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-message-order/0001-user32-Fix-messages-sent-on-a-window-without-WS_CHIL.patch
patching dlls/user32/tests/msg.c
patching dlls/win32u/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-msgbox-Support-WM_COPY-mesg/0001-user32-msgbox-Support-WM_COPY-Message.patch
patching dlls/user32/msgbox.c
patching dlls/user32/tests/dialog.c
patching dlls/user32/tests/resource.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-msgbox-Support-WM_COPY-mesg/0002-user32-msgbox-Use-a-windows-hook-to-trap-Ctrl-C.patch
patching dlls/user32/msgbox.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-rawinput-mouse/0001-server-Add-support-for-absolute-rawinput-mouse-messa.patch
patching server/queue.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-rawinput-mouse/0002-winex11-Clear-the-MOUSEEVENTF_MOVE-flag-when-accumul.patch
patching dlls/winex11.drv/mouse.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-rawinput-mouse/0003-winex11-Add-support-for-absolute-position-in-RawMoti.patch
patching dlls/winex11.drv/mouse.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-rawinput-mouse/0004-server-Add-send_hardware_message-flags-for-rawinput-.patch
patching include/ntuser.h
patching server/protocol.def
patching server/queue.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-rawinput-mouse/0005-winex11-Keep-track-of-mouse-device-and-pointer-butto.patch
patching configure.ac
patching dlls/winex11.drv/keyboard.c
patching dlls/winex11.drv/mouse.c
patching dlls/winex11.drv/x11drv.h
patching dlls/winex11.drv/x11drv_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-rawinput-mouse/0006-winex11-Listen-to-Raw-Motion-Button-events-in-the-de.patch
patching dlls/winex11.drv/event.c
patching dlls/winex11.drv/mouse.c
patching dlls/winex11.drv/window.c
patching dlls/winex11.drv/x11drv.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-rawinput-mouse/0007-winex11-Send-relative-RawMotion-events-position-unpr.patch
patching dlls/winex11.drv/mouse.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-recursive-activation/0001-user32-focus-Prevent-a-recursive-loop-with-the-activ.patch
patching dlls/win32u/input.c
patching dlls/win32u/ntuser_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/user32-recursive-activation/0002-user32-tests-Test-a-recursive-activation-loop-on-WM_.patch
patching dlls/user32/tests/msg.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vcomp_for_dynamic_init_i8/0001-vcomp-Implement-_vcomp_for_dynamic_init_i8.patch
patching dlls/vcomp/main.c
patching dlls/vcomp/vcomp.spec
patching dlls/vcomp100/vcomp100.spec
patching dlls/vcomp110/vcomp110.spec
patching dlls/vcomp120/vcomp120.spec
patching dlls/vcomp140/vcomp140.spec
patching dlls/vcomp90/vcomp90.spec
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/version-VerQueryValue/0001-version-Test-for-VerQueryValueA-try-2.patch
patching dlls/version/tests/info.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vkd3d-latest/0001-Updated-vkd3d-to-a0d52dc38508b76efedcb6fa1df3162a006.patch
patching libs/vkd3d/libs/vkd3d-common/blob.c
patching libs/vkd3d/libs/vkd3d-shader/d3dbc.c
patching libs/vkd3d/libs/vkd3d-shader/fx.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.h
patching libs/vkd3d/libs/vkd3d-shader/hlsl.l
patching libs/vkd3d/libs/vkd3d-shader/hlsl.y
patching libs/vkd3d/libs/vkd3d-shader/hlsl_codegen.c
patching libs/vkd3d/libs/vkd3d-shader/spirv.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_main.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vkd3d-latest/0002-Updated-vkd3d-to-23259263cf662fb203a173b30b90f44cfbb.patch
patching libs/vkd3d/include/vkd3d_shader.h
patching libs/vkd3d/include/vkd3d_types.h
patching libs/vkd3d/libs/vkd3d-shader/d3d_asm.c
patching libs/vkd3d/libs/vkd3d-shader/dxil.c
patching libs/vkd3d/libs/vkd3d-shader/glsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.h
patching libs/vkd3d/libs/vkd3d-shader/hlsl.y
patching libs/vkd3d/libs/vkd3d-shader/ir.c
patching libs/vkd3d/libs/vkd3d-shader/spirv.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_main.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_private.h
patching libs/vkd3d/libs/vkd3d/device.c
patching libs/vkd3d/libs/vkd3d/resource.c
patching libs/vkd3d/libs/vkd3d/vkd3d_main.c
patching libs/vkd3d/libs/vkd3d/vkd3d_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vkd3d-latest/0003-Updated-vkd3d-to-9b0d304f8fe4e6f0d065e4561af9e372e16.patch
patching libs/vkd3d/include/vkd3d_shader.h
patching libs/vkd3d/libs/vkd3d-shader/d3d_asm.c
patching libs/vkd3d/libs/vkd3d-shader/d3dbc.c
patching libs/vkd3d/libs/vkd3d-shader/dxbc.c
patching libs/vkd3d/libs/vkd3d-shader/dxil.c
patching libs/vkd3d/libs/vkd3d-shader/fx.c
patching libs/vkd3d/libs/vkd3d-shader/glsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.h
patching libs/vkd3d/libs/vkd3d-shader/hlsl.l
patching libs/vkd3d/libs/vkd3d-shader/hlsl.y
patching libs/vkd3d/libs/vkd3d-shader/hlsl_codegen.c
patching libs/vkd3d/libs/vkd3d-shader/ir.c
patching libs/vkd3d/libs/vkd3d-shader/spirv.c
patching libs/vkd3d/libs/vkd3d-shader/tpf.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_main.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_private.h
patching libs/vkd3d/libs/vkd3d/device.c
patching libs/vkd3d/libs/vkd3d/vkd3d_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vkd3d-latest/0004-Updated-vkd3d-to-374c5fcbdd91b6b7e6c362c79871ddf30f0.patch
patching libs/vkd3d/libs/vkd3d-shader/glsl.c
patching libs/vkd3d/libs/vkd3d-shader/ir.c
patching libs/vkd3d/libs/vkd3d-shader/spirv.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vkd3d-latest/0005-Updated-vkd3d-to-abf76372e0a44dd3920e3fb796d75e920d0.patch
patching libs/vkd3d/libs/vkd3d-shader/d3dbc.c
patching libs/vkd3d/libs/vkd3d-shader/dxil.c
patching libs/vkd3d/libs/vkd3d-shader/glsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.h
patching libs/vkd3d/libs/vkd3d-shader/hlsl_codegen.c
patching libs/vkd3d/libs/vkd3d-shader/ir.c
patching libs/vkd3d/libs/vkd3d-shader/spirv.c
patching libs/vkd3d/libs/vkd3d-shader/tpf.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_main.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vkd3d-latest/0006-Updated-vkd3d-to-164608a007db3e682fe34b46e9acee49216.patch
patching libs/vkd3d/libs/vkd3d-shader/d3d_asm.c
patching libs/vkd3d/libs/vkd3d-shader/d3dbc.c
patching libs/vkd3d/libs/vkd3d-shader/dxil.c
patching libs/vkd3d/libs/vkd3d-shader/fx.c
patching libs/vkd3d/libs/vkd3d-shader/glsl.c
patching libs/vkd3d/libs/vkd3d-shader/hlsl.h
patching libs/vkd3d/libs/vkd3d-shader/ir.c
patching libs/vkd3d/libs/vkd3d-shader/spirv.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/vkd3d-latest/0007-Updated-vkd3d-to-166dc24b2f73b0541a14815081ee4c8d9ea.patch
patching libs/vkd3d/include/private/vkd3d_common.h
patching libs/vkd3d/include/private/vkd3d_memory.h
patching libs/vkd3d/libs/vkd3d-common/blob.c
patching libs/vkd3d/libs/vkd3d-common/debug.c
patching libs/vkd3d/libs/vkd3d-common/error.c
patching libs/vkd3d/libs/vkd3d-shader/ir.c
patching libs/vkd3d/libs/vkd3d-shader/spirv.c
patching libs/vkd3d/libs/vkd3d-shader/vkd3d_shader_private.h
patching libs/vkd3d/libs/vkd3d/vkd3d_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wbemdisp-ISWbemObject-Invoke/0001-wbemdisp-Support-DISPATCH_METHOD-in-ISWbemObject-Inv.patch
patching dlls/wbemdisp/locator.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wbemdisp-ISWbemObject-Invoke/0002-vbscript-Support-VT_BSTR-VT_ARRAY-Iterator.patch
patching dlls/vbscript/interp.c
patching dlls/vbscript/utils.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wbemdisp-ISWbemObject-Invoke/0003-wbemprox-Support-VT_BYREF-in-to_longlong.patch
patching dlls/wbemprox/query.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wbemdisp-ISWbemObject-Invoke/0004-vbscript-Add-wmi-test.patch
patching dlls/vbscript/tests/lang.vbs
patching dlls/vbscript/tests/run.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windows.networking.connectivity-new-dll/0001-include-Add-windows.networking.connectivity.idl.patch
patching include/windows.networking.connectivity.idl
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windows.networking.connectivity-new-dll/0003-windows.networking.connectivity-Add-stub-dll.patch
patching configure.ac
patching dlls/windows.networking.connectivity/Makefile.in
patching dlls/windows.networking.connectivity/windows.networking.connectivity.spec
patching dlls/windows.networking.connectivity/windows.networking.connectivity_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windows.networking.connectivity-new-dll/0004-windows.networking.connectivity-Implement-IActivatio.patch
patching dlls/windows.networking.connectivity/windows.networking.connectivity_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windows.networking.connectivity-new-dll/0005-windows.networking.connectivity-Implement-INetworkIn.patch
patching dlls/windows.networking.connectivity/windows.networking.connectivity_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windows.networking.connectivity-new-dll/0007-windows.networking.connectivity-Implement-INetworkIn.patch
patching dlls/windows.networking.connectivity/windows.networking.connectivity_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windows.networking.connectivity-new-dll/0008-windows.networking.connectivity-IConnectionProfile-G.patch
patching dlls/windows.networking.connectivity/windows.networking.connectivity_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windowscodecs-GIF_Encoder/0007-windowscodecs-tests-Add-IWICBitmapEncoderInfo-test.patch
patching dlls/windowscodecs/tests/converter.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windowscodecs-TIFF_Support/0015-windowscodecs-Tolerate-partial-reads-in-the-IFD-meta.patch
patching dlls/windowscodecs/metadatahandler.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windowscodecs-TIFF_Support/0016-gdiplus-Add-support-for-more-image-color-formats.patch
patching dlls/gdiplus/image.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/windowscodecs-TIFF_Support/0017-gdiplus-tests-Add-some-tests-for-loading-TIFF-images.patch
patching dlls/gdiplus/tests/image.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wine.inf-Dummy_CA_Certificate/0001-wine.inf.in-Add-invalid-dummy-certificate-to-CA-cert.patch
patching loader/wine.inf.in
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wineboot-HKEY_DYN_DATA/0001-wineboot-Add-some-generic-hardware-in-HKEY_DYN_DATA-.patch
patching programs/wineboot/wineboot.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wineboot-ProxySettings/0001-wineboot-Initialize-proxy-settings-registry-key.patch
patching programs/wineboot/Makefile.in
patching programs/wineboot/wineboot.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winecfg-Libraries/0001-winecfg-Double-click-in-dlls-list-to-edit-item-s-ove.patch
patching programs/winecfg/libraries.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winecfg-Staging/0001-winecfg-Add-staging-tab-for-CSMT.patch
patching programs/winecfg/Makefile.in
patching programs/winecfg/main.c
patching programs/winecfg/resource.h
patching programs/winecfg/staging.c
patching programs/winecfg/winecfg.h
patching programs/winecfg/winecfg.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winecfg-Staging/0002-winecfg-Add-checkbox-to-enable-disable-vaapi-GPU-dec.patch
patching programs/winecfg/resource.h
patching programs/winecfg/staging.c
patching programs/winecfg/winecfg.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winecfg-Staging/0003-winecfg-Add-checkbox-to-enable-disable-EAX-support.patch
patching programs/winecfg/resource.h
patching programs/winecfg/staging.c
patching programs/winecfg/winecfg.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winecfg-Staging/0004-winecfg-Add-checkbox-to-enable-disable-HideWineExpor.patch
patching programs/winecfg/resource.h
patching programs/winecfg/staging.c
patching programs/winecfg/winecfg.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winecfg-Staging/0005-winecfg-Add-option-to-enable-disable-GTK3-theming.patch
patching programs/winecfg/resource.h
patching programs/winecfg/staging.c
patching programs/winecfg/winecfg.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wined3d-Accounting/0001-wined3d-Use-real-values-for-memory-accounting-on-NVI.patch
patching dlls/wined3d/adapter_gl.c
patching dlls/wined3d/device.c
patching dlls/wined3d/wined3d_gl.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wined3d-WINED3DFMT_B8G8R8X8_UNORM/0001-wined3d-Implement-WINED3DFMT_B8G8R8X8_UNORM-to-WINED.patch
patching dlls/wined3d/surface.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wined3d-atomic_minmax_merge/0001-wined3d-Merged-ATOMIC_IMIN-and-ATOMIC_UMIN-together.patch
patching dlls/wined3d/glsl_shader.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wined3d-rotate-WINED3D_SWAP_EFFECT_DISCARD/0001-wined3d-Do-not-rotate-WINED3D_SWAP_EFFECT_DISCARD-sw.patch
patching dlls/wined3d/swapchain.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wined3d-unset-flip-gdi/0001-wined3d-Dont-set-DDSCAPS_FLIP-for-gdi-renderer.patch
patching dlls/wined3d/adapter_gl.c
patching dlls/wined3d/adapter_vk.c
patching dlls/wined3d/directx.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wined3d-wined3d_guess_gl_vendor/0001-wined3d-Also-check-for-Brian-Paul-to-detect-Mesa-gl_.patch
patching dlls/wined3d/adapter_gl.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wined3d-zero-inf-shaders/0001-wined3d-Add-a-setting-to-workaround-0-inf-problem-in.patch
patching dlls/wined3d/glsl_shader.c
patching dlls/wined3d/wined3d_main.c
patching dlls/wined3d/wined3d_private.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winedbg-Process_Arguments/0001-programs-winedbg-Print-process-arguments-in-info-thr.patch
patching programs/winedbg/info.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winemac.drv-no-flicker-patch/0001-winemac.drv-No-Flicker-patch.patch
patching dlls/winemac.drv/macdrv.h
patching dlls/winemac.drv/macdrv_main.c
patching dlls/winemac.drv/opengl.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winemapi-user-xdg-mail/0001-winemapi-Directly-use-xdg-email-if-available-enablin.patch
patching dlls/winemapi/Makefile.in
patching dlls/winemapi/sendmail.c
patching dlls/winemapi/winemapi_private.h
patching dlls/winemapi/xdg-email.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winepulse-PulseAudio_Support/0001-winepulse.drv-Use-a-separate-mainloop-and-ctx-for-pu.patch
patching dlls/winepulse.drv/pulse.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winepulse-aux_channels/0001-winepulse-Add-aux0-and-aux1-channels.patch
patching dlls/winepulse.drv/pulse.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-CandidateWindowPos/0001-winex11.drv-Update-a-candidate-window-s-position-wit.patch
patching dlls/win32u/driver.c
patching dlls/win32u/input.c
patching dlls/winex11.drv/init.c
patching dlls/winex11.drv/x11drv.h
patching dlls/winex11.drv/xim.c
patching include/wine/gdi_driver.h
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0001-winecfg-Move-input-config-options-to-a-dedicated-tab.patch
patching MAINTAINERS
patching programs/winecfg/Makefile.in
patching programs/winecfg/input.c
patching programs/winecfg/main.c
patching programs/winecfg/resource.h
patching programs/winecfg/winecfg.h
patching programs/winecfg/winecfg.rc
patching programs/winecfg/x11drvdlg.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0002-winex11-Always-create-the-HKCU-configuration-registr.patch
patching dlls/winex11.drv/x11drv_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0003-winex11-Write-supported-keyboard-layout-list-in-regi.patch
patching dlls/winex11.drv/keyboard.c
patching dlls/winex11.drv/x11drv.h
patching dlls/winex11.drv/x11drv_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0004-winecfg-Add-a-keyboard-layout-selection-config-optio.patch
patching programs/winecfg/input.c
patching programs/winecfg/resource.h
patching programs/winecfg/winecfg.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0005-winex11-Use-the-user-configured-keyboard-layout-if-a.patch
patching dlls/winex11.drv/keyboard.c
patching dlls/winex11.drv/x11drv.h
patching dlls/winex11.drv/x11drv_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0006-winecfg-Add-a-keyboard-scancode-detection-toggle-opt.patch
patching programs/winecfg/input.c
patching programs/winecfg/resource.h
patching programs/winecfg/winecfg.rc
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0007-winex11-Use-scancode-high-bit-to-set-KEYEVENTF_EXTEN.patch
patching dlls/winex11.drv/keyboard.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0008-winex11-Support-fixed-X11-keycode-to-scancode-conver.patch
patching dlls/winex11.drv/keyboard.c
patching dlls/winex11.drv/x11drv.h
patching dlls/winex11.drv/x11drv_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Fixed-scancodes/0009-winex11-Disable-keyboard-scancode-auto-detection-by-.patch
patching dlls/winex11.drv/x11drv_main.c
patching programs/winecfg/input.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-MWM_Decorations/0001-winex11.drv-Don-t-use-MWM_DECOR_RESIZEH-window-resiz.patch
patching dlls/winex11.drv/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-MWM_Decorations/0002-winex11.drv-Don-t-add-MWM_DECOR_BORDER-to-windows-wi.patch
patching dlls/winex11.drv/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-UpdateLayeredWindow/0001-winex11-Fix-alpha-blending-in-X11DRV_UpdateLayeredWi.patch
patching dlls/winex11.drv/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-WM_WINDOWPOSCHANGING/0001-winex11.drv-Send-WM_WINDOWPOSCHANGING-WM_WINDOWPOSCH.patch
patching dlls/winex11.drv/event.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-Window_Style/0001-winex11-Fix-handling-of-window-attributes-for-WS_EX_.patch
patching dlls/winex11.drv/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-XEMBED/0001-winex11-Enable-disable-windows-when-they-are-un-mapped.patch
patching dlls/winex11.drv/event.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11-ime-check-thread-data/0001-winex11.drv-handle-missing-thread-data-in-X11DRV_get_ic.patch
patching dlls/winex11.drv/xim.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winex11.drv-Query_server_position/0001-winex11.drv-window-Query-the-X-server-for-the-actual.patch
patching dlls/winex11.drv/window.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wininet-Cleanup/0001-wininet-tests-Add-more-tests-for-cookies.patch
patching dlls/wininet/tests/http.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wininet-Cleanup/0002-wininet-tests-Test-auth-credential-reusage-with-host.patch
patching dlls/wininet/tests/http.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wininet-Cleanup/0003-wininet-tests-Check-cookie-behaviour-when-overriding.patch
patching dlls/wininet/tests/http.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wininet-Cleanup/0004-wininet-Strip-filename-if-no-path-is-set-in-cookie.patch
patching dlls/wininet/http.c
patching dlls/wininet/tests/http.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wininet-Cleanup/0005-wininet-Replacing-header-fields-should-fail-if-they-.patch
patching dlls/wininet/http.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/winmm-mciSendCommandA/0001-winmm-Do-not-crash-in-Win-9X-mode-when-an-invalid-de.patch
patching dlls/winmm/mci.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wintab32-improvements/0002-wintab32-Set-lcSysExtX-Y-for-the-first-index-of-WTI_.patch
patching dlls/wintab32/context.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wintab32-improvements/0003-winex11-Handle-negative-orAltitude-values.patch
patching dlls/winex11.drv/wintab.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wintab32-improvements/0004-winex11.drv-Support-multiplex-categories-WTI_DSCTXS-.patch
patching dlls/winex11.drv/wintab.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wintab32-improvements/0005-winex11-Support-WTI_STATUS-in-WTInfo.patch
patching dlls/winex11.drv/wintab.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wintrust-WTHelperGetProvCertFromChain/0001-wintrust-Add-parameter-check-in-WTHelperGetProvCertF.patch
patching dlls/wintrust/tests/softpub.c
patching dlls/wintrust/wintrust_main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/wscript-support-d-u-switches/0001-wscript-return-TRUE-for-d-and-u-stub-switches.patch
patching programs/wscript/main.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/xactengine-initial/0001-x3daudio1_7-Create-import-library.patch
patching dlls/x3daudio1_7/Makefile.in
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/xactengine-initial/0003-xactengine3_7-tests-Add-Global-settings-test.patch
patching dlls/xactengine3_7/tests/Makefile.in
patching dlls/xactengine3_7/tests/globals.xgs
patching dlls/xactengine3_7/tests/rsrc.rc
patching dlls/xactengine3_7/tests/xact3.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/xactengine3_7-PrepareWave/0002-xactengine3_7-Implement-IXACT3Engine-PrepareStreamin.patch
patching dlls/xactengine3_7/xact_dll.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/xactengine3_7-PrepareWave/0003-xactengine3_7-Implement-IXACT3Engine-PrepareInMemory.patch
patching dlls/xactengine3_7/xact_dll.c
/build/wine-9.5/staging/../patches/gitapply.sh -d /build/wine-9.5 < /build/wine-9.5/staging/../patches/xactengine3_7-PrepareWave/0004-xactengine-Implement-IXACT3Cue-SetOutputVoiceMatrix.patch
patching dlls/xactengine3_7/xact_dll.c
autoreconf -f
./tools/make_requests
include/wine/server_protocol.h updated
include/wine/server_protocol.h updated
server/trace.c updated
server/request.h updated
applying patch /nix/store/p2qhadv6sgc1dk60wqxnnnrpsh25ci1l-cert-path.patch
patching file dlls/crypt32/unixlib.c
Hunk #1 succeeded at 660 (offset 6 lines).
applying patch /nix/store/mhdh3kzkmsldjj1l8si043y83dqlx956-vinegar-wine-segregrevert.patch
patching file dlls/ntdll/signal_x86_64.c
Hunk #1 FAILED at 559.
1 out of 1 hunk FAILED -- saving rejects to file dlls/ntdll/signal_x86_64.c.rej
patching file dlls/ntdll/tests/exception.c
Hunk #1 succeeded at 1774 (offset -51 lines).
Hunk #2 FAILED at 3278.
Hunk #3 FAILED at 3618.
Hunk #4 FAILED at 3639.
Hunk #5 succeeded at 3957 (offset -446 lines).
3 out of 5 hunks FAILED -- saving rejects to file dlls/ntdll/tests/exception.c.rej
patching file dlls/ntdll/unix/signal_x86_64.c
Hunk #1 succeeded at 423 with fuzz 2 (offset 10 lines).
Hunk #2 succeeded at 826 (offset 13 lines).
Hunk #3 succeeded at 865 (offset 13 lines).
Hunk #4 succeeded at 897 (offset 13 lines).
Hunk #5 succeeded at 1067 (offset 10 lines).
Hunk #6 succeeded at 1138 (offset 5 lines).
Hunk #7 succeeded at 1371 (offset 1 line).
Hunk #8 succeeded at 2808 (offset 260 lines).
Hunk #9 succeeded at 2828 with fuzz 1 (offset 262 lines).
Hunk #10 succeeded at 2893 (offset 264 lines).
Hunk #11 succeeded at 2912 (offset 264 lines).
Hunk #12 succeeded at 3030 (offset 271 lines).
Hunk #13 succeeded at 3057 with fuzz 1 (offset 277 lines).
Hunk #14 succeeded at 3075 (offset 277 lines).
Hunk #15 succeeded at 3148 (offset 277 lines).
Hunk #16 succeeded at 3196 (offset 277 lines).
Hunk #17 succeeded at 3220 (offset 277 lines).
Hunk #18 succeeded at 3228 (offset 277 lines).
```
