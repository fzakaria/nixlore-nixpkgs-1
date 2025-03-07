From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] meson: remove bitcode patch
Date: Fri, 07 Mar 2025 20:18:28 +0000
Message-ID: <388016.patch.2d0f3e7d6ae6@nixpkgs.nixlore.dev>
In-Reply-To: <388016@nixpkgs.nixlore.dev>
References: <388016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388016/commits/2d0f3e7d6ae6abeea23847ac80412855cddb6095
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn’t be necessary. We do still disable the test, because `ld64`
refuses to compile bitcode (and `ld-prime` just ignores the option);
Apple dropped support for bitcode quite a while ago.
---
 .../me/meson/006-disable-bitcode.patch        | 30 -------------------
 pkgs/by-name/me/meson/package.nix             |  3 --
 2 files changed, 33 deletions(-)
 delete mode 100644 pkgs/by-name/me/meson/006-disable-bitcode.patch

diff --git a/pkgs/by-name/me/meson/006-disable-bitcode.patch b/pkgs/by-name/me/meson/006-disable-bitcode.patch
deleted file mode 100644
index d4aa6a271aa6..000000000000
--- a/pkgs/by-name/me/meson/006-disable-bitcode.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/mesonbuild/compilers/mixins/clang.py b/mesonbuild/compilers/mixins/clang.py
-index d99dc3abf..6b8f75165 100644
---- a/mesonbuild/compilers/mixins/clang.py
-+++ b/mesonbuild/compilers/mixins/clang.py
-@@ -54,11 +54,7 @@ class ClangCompiler(GnuLikeCompiler):
-             {OptionKey('b_colorout'), OptionKey('b_lto_threads'), OptionKey('b_lto_mode'), OptionKey('b_thinlto_cache'),
-              OptionKey('b_thinlto_cache_dir')})
- 
--        # TODO: this really should be part of the linker base_options, but
--        # linkers don't have base_options.
--        if isinstance(self.linker, AppleDynamicLinker):
--            self.base_options.add(OptionKey('b_bitcode'))
--        elif isinstance(self.linker, MSVCDynamicLinker):
-+        if isinstance(self.linker, MSVCDynamicLinker):
-             self.base_options.add(OptionKey('b_vscrt'))
-         # All Clang backends can also do LLVM IR
-         self.can_compile_suffixes.add('ll')
-diff --git a/mesonbuild/linkers/linkers.py b/mesonbuild/linkers/linkers.py
-index 4eec82edd..6db5c6af0 100644
---- a/mesonbuild/linkers/linkers.py
-+++ b/mesonbuild/linkers/linkers.py
-@@ -796,7 +796,7 @@ class AppleDynamicLinker(PosixDynamicLinkerMixin, DynamicLinker):
-         return self._apply_prefix('-headerpad_max_install_names')
- 
-     def bitcode_args(self) -> T.List[str]:
--        return self._apply_prefix('-bitcode_bundle')
-+        raise MesonException('Nixpkgs cctools does not support bitcode bundles')
- 
-     def fatal_warnings(self) -> T.List[str]:
-         return self._apply_prefix('-fatal_warnings')
diff --git a/pkgs/by-name/me/meson/package.nix b/pkgs/by-name/me/meson/package.nix
index dcf1fa020c2f..8511a3240ef5 100644
--- a/pkgs/by-name/me/meson/package.nix
+++ b/pkgs/by-name/me/meson/package.nix
@@ -74,9 +74,6 @@ python3.pkgs.buildPythonApplication rec {
     # https://github.com/NixOS/nixpkgs/issues/86131#issuecomment-711051774
     ./005-boost-Do-not-add-system-paths-on-nix.patch
 
-    # Nixpkgs cctools does not have bitcode support.
-    ./006-disable-bitcode.patch
-
     # This edge case is explicitly part of meson but is wrong for nix
     ./007-freebsd-pkgconfig-path.patch
   ];
