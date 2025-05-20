From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] fix create sub path if needed
Date: Tue, 20 May 2025 14:26:05 +0000
Message-ID: <409083.patch.f97338dc508b@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/f97338dc508be3ea111734db28065f00e6c69449
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/default.nix                      |  5 +++++
 .../src/nixos_render_docs/manual.py               | 15 +++++++++++----
 .../src/tests/test_split_pages.py                 |  2 +-
 .../src/tmp/generated_test/appendix.md            |  3 ---
 4 files changed, 17 insertions(+), 8 deletions(-)
 delete mode 100644 pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md

diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
index 33a2e250f0a3..537b29ce0a8c 100644
--- a/nixos/doc/manual/default.nix
+++ b/nixos/doc/manual/default.nix
@@ -192,6 +192,7 @@ rec {
           --script ./anchor-use.js \
           --toc-depth 1 \
           --chunk-toc-depth 1 \
+          --into-pages \
           ./manual.md \
           $dst/${common.indexPath}
 
@@ -199,7 +200,11 @@ rec {
 
         mkdir -p $out/nix-support
         echo "nix-build out $out" >> $out/nix-support/hydra-build-products
+
         echo "doc manual $dst" >> $out/nix-support/hydra-build-products
+
+        ${pkgs.ripgrep}/bin/rg /nix/store
+        ${pkgs.eza}/bin/eza --tree
       ''; # */
 
   # Alias for backward compatibility. TODO(@oxij): remove eventually.
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 905436291965..408a697996ec 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -364,10 +364,17 @@ class ManualHTMLRenderer(RendererMixin, HTMLRenderer):
 
         scripts = self._html_params.scripts
         if self._redirects:
-            redirects_name = f'{toc.target.path.split('.html')[0]}-redirects.js'
-            with open(self._base_path / redirects_name, 'w') as file:
-                file.write(self._redirects.get_redirect_script(toc.target.path))
-            scripts.append(f'./{redirects_name}')
+            redirects_file_name = f'{toc.target.path.split('.html')[0]}-redirects.js'
+            redirects_path = Path(f'{Path(self._base_path)}/{redirects_file_name}')
+
+            # TODO: Is this the best place to create the directory ?
+            if not redirects_path.parent.exists():
+                redirects_path.parent.mkdir(parents=True, exist_ok=True)
+
+            with open(redirects_path.as_posix(), 'w') as file:
+                file.write(self._redirects.get_redirect_script(str(self._outfile)))
+
+            scripts.append(redirects_file_name)
 
         return "\n".join([
             '<?xml version="1.0" encoding="utf-8" standalone="no"?>',
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
index b75c1a91d53d..a59de3596852 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/test_split_pages.py
@@ -22,5 +22,5 @@ def test_chapters(tmp_path: Path):
     run_test(tmp_path, md)
 
     for f in tmp_path.iterdir():
-        shutil.copytree(tmp_path, "tmp/generated_test", dirs_exist_ok=True)
+        shutil.copytree(tmp_path, "src/tmp/generated_test", dirs_exist_ok=True)
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md b/pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md
deleted file mode 100644
index 042b4d9e6b9f..000000000000
--- a/pkgs/by-name/ni/nixos-render-docs/src/tmp/generated_test/appendix.md
+++ /dev/null
@@ -1,3 +0,0 @@
-# appendix {#appendix}
-
-content
