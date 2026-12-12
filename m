From: "robby" <rhorv@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] auto-patchelf: prefer matching $ORIGIN paths for duplicate libraries
Date: Sat, 12 Dec 2026 17:34:53 +0000
Message-ID: <601437.patch.e88f8062448a@nixpkgs.nixlore.dev>
In-Reply-To: <601437@nixpkgs.nixlore.dev>
References: <601437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601437/commits/e88f8062448aa0c48f5de40e3da73746a310a71a
X-GitHub-Login: h0rv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (OpenAI GPT-6.3 Astra, gpt-6.3-astra)
---
 .../au/auto-patchelf/source/auto-patchelf.py   | 18 ++++++++++++------
 .../default.nix                                |  3 +++
 2 files changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
index bd0ca4ce7948..e8c6e6d27677 100644
--- a/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
+++ b/pkgs/by-name/au/auto-patchelf/source/auto-patchelf.py
@@ -207,11 +207,17 @@ def populate_cache(initial: list[Path], recursive: bool =False) -> None:
                     raise
 
 
-def find_dependency(soname: str, soarch: str, soabi: str) -> Optional[Path]:
-    for lib, libabi in soname_cache[(soname, soarch)]:
-        if osabi_are_compatible(soabi, libabi):
-            return lib
-    return None
+def find_dependency(soname: str, soarch: str, soabi: str, binary: Path, rpaths: list[str]) -> Optional[Path]:
+    libs = [lib for lib, libabi in soname_cache[(soname, soarch)]
+            if osabi_are_compatible(soabi, libabi)]
+    if len(libs) > 1:
+        for rpath in rpaths:
+            if "$ORIGIN" not in rpath:
+                continue
+            for lib in libs:
+                if find_first_matching_rpath_with_origin(binary, lib, [rpath]):
+                    return lib
+    return libs[0] if libs else None
 
 
 def find_first_matching_rpath_with_origin(binary: Path, lib_dir: Path, rpaths: list[str]) -> Optional[Path]:
@@ -453,7 +459,7 @@ def auto_patchelf_file(
             elif is_libc and not keep_libc:
                 was_found = True
                 break
-            elif found_dependency := find_dependency(candidate.name, file_arch, file_osabi):
+            elif found_dependency := find_dependency(candidate.name, file_arch, file_osabi, path, existing_rpaths):
                 origin_rpath_entry = find_first_matching_rpath_with_origin(path, found_dependency, existing_rpaths) if preserve_origin else None
                 rpath.append(origin_rpath_entry or found_dependency)
                 dep = Dependency(file=path, name=candidate, found=True, location=found_dependency)
diff --git a/pkgs/test/auto-patchelf-hook-preserve-origin/default.nix b/pkgs/test/auto-patchelf-hook-preserve-origin/default.nix
index 7685f41e91c9..9d43fa66f1a2 100644
--- a/pkgs/test/auto-patchelf-hook-preserve-origin/default.nix
+++ b/pkgs/test/auto-patchelf-hook-preserve-origin/default.nix
@@ -37,6 +37,9 @@ let
       cp ${lib.getDev foo}/lib/* ${lib.getDev bar}/lib/* $out/lib/
       cp lib-check $out/bin/
 
+      # bin sorts before lib, but only the libfoo.so in $ORIGIN/../lib exports foo.
+      cp $out/lib/libbar.so $out/bin/libfoo.so
+
       # Make sure the binary still works
       $out/bin/lib-check
     '';
