From: "Ben Gamari" <ben@smart-cactus.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openmodelica: Always link with CXX
Date: Fri, 27 Jun 2025 02:05:57 +0000
Message-ID: <420403.patch.71854bf74445@nixpkgs.nixlore.dev>
In-Reply-To: <420403@nixpkgs.nixlore.dev>
References: <420403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420403/commits/71854bf74445b528fccd38bcb7ff5931aa4de32e
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise simulation builds fail with linker errors of the form:
```
clang -I. -o Test Test.o Test_functions.o Test_records.o Test_01exo.o Test_02nls.o Test_03lsy.o Test_04set.o Test_05evt.o Test_06inz.o Test_07dly.o Test_08bnd.o Test_09alg.o Test_10asr.o Test_11mix.o Test_12jac.o Test_13opt.o Test_14lnz.o Test_15syn.o Test_16dae.o Test_17inl.o Test_18spd.o -L"/mnt/data/exp/nixpkgs/modelica"    -Os -DOM_HAVE_PTHREADS -fPIC -falign-functions -mfpmath=sse -fno-dollars-in-identifiers -Wno-parentheses-equality     -I"/nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/include/omc/c" -I"/nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/include/omc" -I. -DOPENMODELICA_XML_FROM_FILE_AT_RUNTIME -DOMC_MODEL_PREFIX=Test -DOMC_NUM_MIXED_SYSTEMS=0 -DOMC_NUM_LINEAR_SYSTEMS=2 -DOMC_NUM_NONLINEAR_SYSTEMS=2 -DOMC_NDELAY_EXPRESSIONS=0 -DOMC_NVAR_STRING=0 -L"/nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib/x86_64-linux-gnu/omc" -L"/nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib" -Wl,-rpath,"/nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib/x86_64-linux-gnu/omc"  -Wl,-rpath,"/nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib"   -Wl,--no-as-needed -Wl,--disable-new-dtags -lSimulationRuntimeC -L/nix/store/wa3spl9jq22vw0jrrfj93fmsn2ibjp9k-lapack-3/lib -llapack -lm -lomcgc -lpthread -rdynamic -Wl,--no-undefined
/nix/store/hzw38c3f7s0w200cgk9645z53al7k8lw-binutils-2.44/bin/ld: /nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `std::__detail::_List_node_base::_M_hook(std::__detail::_List_node_base*)'
/nix/store/hzw38c3f7s0w200cgk9645z53al7k8lw-binutils-2.44/bin/ld: /nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `__cxa_pure_virtual'
/nix/store/hzw38c3f7s0w200cgk9645z53al7k8lw-binutils-2.44/bin/ld: /nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `std::__detail::_List_node_base::_M_unhook()'
/nix/store/hzw38c3f7s0w200cgk9645z53al7k8lw-binutils-2.44/bin/ld: /nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `std::__detail::_List_node_base::swap(std::__detail::_List_node_base&, std::__detail::_List_node_base&)'
/nix/store/hzw38c3f7s0w200cgk9645z53al7k8lw-binutils-2.44/bin/ld: /nix/store/7rg9y0rbxbrz68x3j0fmarh8xv7kxlsn-omedit-omhome/lib/x86_64-linux-gnu/omc/libSimulationRuntimeC.so: undefined reference to `std::__detail::_List_node_base::_M_transfer(std::__detail::_List_node_base*, std::__detail::_List_node_base*)'
```
---
 .../omcompiler/always-compile-with-cxx.patch  | 21 +++++++++++++++++++
 .../misc/openmodelica/omcompiler/default.nix  |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/applications/science/misc/openmodelica/omcompiler/always-compile-with-cxx.patch

diff --git a/pkgs/applications/science/misc/openmodelica/omcompiler/always-compile-with-cxx.patch b/pkgs/applications/science/misc/openmodelica/omcompiler/always-compile-with-cxx.patch
new file mode 100644
index 000000000000..e7de84f51e3e
--- /dev/null
+++ b/pkgs/applications/science/misc/openmodelica/omcompiler/always-compile-with-cxx.patch
@@ -0,0 +1,21 @@
+diff --git a/OMCompiler/Compiler/Template/CodegenC.tpl b/OMCompiler/Compiler/Template/CodegenC.tpl
+index c679d4502c..620b7de3e2 100644
+--- a/OMCompiler/Compiler/Template/CodegenC.tpl
++++ b/OMCompiler/Compiler/Template/CodegenC.tpl
+@@ -7104,14 +7104,14 @@ case SIMCODE(modelInfo=MODELINFO(varInfo=varInfo as VARINFO(__)), delayedExps=DE
+   .PHONY: $(CFILES)
+ 
+   omc_main_target: $(MAINOBJ) <%fileNamePrefix%>_functions.h <%fileNamePrefix%>_literals.h $(OFILES)
+-  <%\t%><% if Flags.getConfigBool(Flags.PARMODAUTO) then '$(CXX)' else '$(CC)'%> -I. -o <%fileNamePrefix%>$(EXEEXT) $(MAINOBJ) $(OFILES) $(DIREXTRA) <%libsPos1%> <%libsPos2%> $(CFLAGS) $(CPPFLAGS) $(LDFLAGS)
++  <%\t%>$(CXX) -I. -o <%fileNamePrefix%>$(EXEEXT) $(MAINOBJ) $(OFILES) $(DIREXTRA) <%libsPos1%> <%libsPos2%> $(CFLAGS) $(CPPFLAGS) $(LDFLAGS)
+   <% if stringEq(Config.simCodeTarget(),"JavaScript") then '<%\t%>rm -f <%fileNamePrefix%>'%>
+   <% if stringEq(Config.simCodeTarget(),"JavaScript") then '<%\t%>ln -s <%fileNamePrefix%>_node.js <%fileNamePrefix%>'%>
+   <% if stringEq(Config.simCodeTarget(),"JavaScript") then '<%\t%>chmod +x <%fileNamePrefix%>_node.js'%>
+ 
+   omc_dll_target: $(MAINOBJ) <%fileNamePrefix%>_functions.h <%fileNamePrefix%>_literals.h $(OFILES)
+   <%\t%>$(CC) -DOMC_DLL_MAIN_DEFINE -o $(MAINOBJ) -c $(MAINFILE) $(DIREXTRA) <%libsPos1%> <%libsPos2%> $(CFLAGS) $(CPPFLAGS) $(LDFLAGS)
+-  <%\t%><% if Flags.getConfigBool(Flags.PARMODAUTO) then '$(CXX)' else '$(CC)'%> -shared -I. -o <%fileNamePrefix%>$(DLLEXT) $(MAINOBJ) $(OFILES) $(DIREXTRA) <%libsPos1%> <%libsPos2%> $(CFLAGS) $(CPPFLAGS) $(LDFLAGS)
++  <%\t%>$(CXX) -shared -I. -o <%fileNamePrefix%>$(DLLEXT) $(MAINOBJ) $(OFILES) $(DIREXTRA) <%libsPos1%> <%libsPos2%> $(CFLAGS) $(CPPFLAGS) $(LDFLAGS)
+ 
+   clean:
+   <%\t%>@rm -f <%fileNamePrefix%>_records.o $(MAINOBJ)
diff --git a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
index 20eb96adaf33..34e2f90948ed 100644
--- a/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
+++ b/pkgs/applications/science/misc/openmodelica/omcompiler/default.nix
@@ -49,6 +49,10 @@ mkOpenModelicaDerivation (
       binutils
     ];
 
+    patches = [
+      ./always-compile-with-cxx.patch
+    ];
+
     postPatch = ''
       sed -i -e '/^\s*AR=ar$/ s/ar/${stdenv.cc.targetPrefix}ar/
                  /^\s*ar / s/ar /${stdenv.cc.targetPrefix}ar /
