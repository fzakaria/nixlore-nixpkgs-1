From: "Adrien Faure" <adrien.faure@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] fix tests for single page generation
Date: Tue, 20 May 2025 14:26:03 +0000
Message-ID: <409083.patch.c50d09cf85bd@nixpkgs.nixlore.dev>
In-Reply-To: <409083@nixpkgs.nixlore.dev>
References: <409083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409083/commits/c50d09cf85bd2f15a540a720c6cbe695675b47fb
X-GitHub-Login: adfaure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ni/nixos-render-docs/src/nixos_render_docs/manual.py        | 2 +-
 .../ni/nixos-render-docs/src/nixos_render_docs/redirects.py     | 2 --
 .../src/tests/samples/test_chapters/chapters/chapters.md        | 1 -
 3 files changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
index 869c5581f9fb..abd4d008919f 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/manual.py
@@ -771,7 +771,7 @@ class HTMLConverter(BaseConverter[ManualHTMLRenderer]):
                         else:
                             sub_file = Path(_path).with_suffix(".html").name
                     else:
-                        sub_file = Path(target_file).name
+                        sub_file = target_file
 
                     result += self._collect_ids(sub, in_file, sub_file, subtyp, si == 0 and sub_file != target_file)
 
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
index cd7e271d188e..5669b0aa27b4 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
+++ b/pkgs/by-name/ni/nixos-render-docs/src/nixos_render_docs/redirects.py
@@ -99,8 +99,6 @@ class Redirects:
           - Identifiers must not be identical to any historical location's anchor of the same output path
           - The first element of an identifier's redirects list must denote its current location.
         """
-        return
-
         xref_targets = {}
         ignored_identifier_patterns = ("opt-", "auto-generated-", "function-library-", "service-opt-", "systemd-service-opt")
         for id, target in initial_xref_targets.items():
diff --git a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
index 5231c2820a65..6d5dd07db25f 100644
--- a/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
+++ b/pkgs/by-name/ni/nixos-render-docs/src/tests/samples/test_chapters/chapters/chapters.md
@@ -3,5 +3,4 @@
 ```{=include=} chapters
 chapter1.chapter.md
 chapter2.chapter.md
-/nix/store/9vqpq87c2jv40r3rc1nmrdkylrkfxnvy-pantheon.md
 ```
