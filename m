From: "Schweber" <64630479+Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zathura: make Plugins selectable
Date: Tue, 21 Jan 2025 16:11:43 +0000
Message-ID: <375576.patch.ce7e8f29449d@nixpkgs.nixlore.dev>
In-Reply-To: <375576@nixpkgs.nixlore.dev>
References: <375576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375576/commits/ce7e8f29449da4143b2f0aa6dbabc6b52b0cfd8f
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/zathura/wrapper.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/zathura/wrapper.nix b/pkgs/applications/misc/zathura/wrapper.nix
index 6f5d5bcee4e1..27a2c5511eb9 100644
--- a/pkgs/applications/misc/zathura/wrapper.nix
+++ b/pkgs/applications/misc/zathura/wrapper.nix
@@ -10,10 +10,13 @@
   zathura_pdf_poppler,
   file,
   useMupdf,
+  withCb,
+  withDjvu,
+  withPs,
   plugins ? [
-    zathura_djvu
-    zathura_ps
-    zathura_cb
+    (if withCb then zathura_cb else "")
+    (if withDjvu then zathura_djvu else "")
+    (if withPs then zathura_ps else "")
     (if useMupdf then zathura_pdf_mupdf else zathura_pdf_poppler)
   ],
   stdenv,
