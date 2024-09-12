From: "Tomodachi94" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/hooks/desktop-file-utils: document hook
Date: Thu, 12 Sep 2024 01:02:21 +0000
Message-ID: <341280.patch.9baf2743ad56@nixpkgs.nixlore.dev>
In-Reply-To: <341280@nixpkgs.nixlore.dev>
References: <341280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341280/commits/9baf2743ad56503631b11d0a1e4adfae4f44a159
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/hooks/desktop-file-utils.section.md | 5 +++++
 doc/hooks/index.md                      | 1 +
 2 files changed, 6 insertions(+)
 create mode 100644 doc/hooks/desktop-file-utils.section.md

diff --git a/doc/hooks/desktop-file-utils.section.md b/doc/hooks/desktop-file-utils.section.md
new file mode 100644
index 000000000000..41cc3cad0d0c
--- /dev/null
+++ b/doc/hooks/desktop-file-utils.section.md
@@ -0,0 +1,5 @@
+# desktop-file-utils {#desktop-file-utils}
+
+This setup hook removes the MIME cache (located at `$out/share/applications/mimeinfo.cache`) in the `preFixupPhase`.
+
+This hook is necessary because `mimeinfo.cache` can be created when a package uses `desktop-file-utils`, resulting in collisions if multiple packages are installed that contain this file (as in [#48295](https://github.com/NixOS/nixpkgs/issues/48295)).
diff --git a/doc/hooks/index.md b/doc/hooks/index.md
index 6d01c6cbcbe5..42bcce3e0ad5 100644
--- a/doc/hooks/index.md
+++ b/doc/hooks/index.md
@@ -11,6 +11,7 @@ autopatchelf.section.md
 bmake.section.md
 breakpoint.section.md
 cmake.section.md
+desktop-file-utils.section.md
 gdk-pixbuf.section.md
 ghc.section.md
 gnome.section.md
