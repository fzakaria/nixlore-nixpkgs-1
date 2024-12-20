From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_19.libclc: fix cross compilation
Date: Fri, 20 Dec 2024 03:31:50 +0000
Message-ID: <366701.c2556218014@nixpkgs.nixlore.dev>
In-Reply-To: <366701@nixpkgs.nixlore.dev>
References: <366701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366701#issuecomment-2556218014
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesa build still fails, requires:
```diff
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 5e2651b764b3..310007311848 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -138,6 +138,7 @@ in stdenv.mkDerivation {

   patches = [
     ./opencl.patch
+    ./mesa-clc-cross.patch
   ];

   postPatch = ''
diff --git a/pkgs/development/libraries/mesa/mesa-clc-cross.patch b/pkgs/development/libraries/mesa/mesa-clc-cross.patch
new file mode 100644
index 000000000000..e94c136ce385
--- /dev/null
+++ b/pkgs/development/libraries/mesa/mesa-clc-cross.patch
@@ -0,0 +1,13 @@
+diff --git a/src/compiler/clc/meson.build b/src/compiler/clc/meson.build
+index 74767d08d..1194e0e0f 100644
+--- a/src/compiler/clc/meson.build
++++ b/src/compiler/clc/meson.build
+@@ -124,8 +124,4 @@ prog_mesa_clc = executable(
+   c_args : [pre_args, no_override_init_args],
+   link_args : [ld_args_build_id],
+   dependencies : [idep_mesaclc, dep_llvm, dep_spirv_tools, idep_getopt],
+-  # If we can run host binaries directly, just build mesa_clc for the host.
+-  # Most commonly this happens when doing a cross compile from an x86_64 build
+-  # machine to an x86 host
+-  native : not meson.can_run_host_binaries(),
+ )
```
