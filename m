From: "musjj" <72612857+musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] mozc-ut: move to by-name
Date: Sat, 05 Oct 2024 14:27:04 +0000
Message-ID: <346680.patch.b8c086008602@nixpkgs.nixlore.dev>
In-Reply-To: <346680@nixpkgs.nixlore.dev>
References: <346680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346680/commits/b8c086008602dcac53875e89c8aa0e3b46a65d20
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozc-ut/package.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     | 11 -----------
 2 files changed, 23 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/mo/mozc-ut/package.nix

diff --git a/pkgs/by-name/mo/mozc-ut/package.nix b/pkgs/by-name/mo/mozc-ut/package.nix
new file mode 100644
index 000000000000..a758f1e8d622
--- /dev/null
+++ b/pkgs/by-name/mo/mozc-ut/package.nix
@@ -0,0 +1,23 @@
+{
+  mozc,
+  mozcdic-ut-alt-cannadic,
+  mozcdic-ut-edict2,
+  mozcdic-ut-jawiki,
+  mozcdic-ut-neologd,
+  mozcdic-ut-personal-names,
+  mozcdic-ut-place-names,
+  mozcdic-ut-skk-jisyo,
+  mozcdic-ut-sudachidict,
+}:
+mozc.override {
+  dictionaries = [
+    mozcdic-ut-alt-cannadic
+    mozcdic-ut-edict2
+    mozcdic-ut-jawiki
+    mozcdic-ut-neologd
+    mozcdic-ut-personal-names
+    mozcdic-ut-place-names
+    mozcdic-ut-skk-jisyo
+    mozcdic-ut-sudachidict
+  ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 147714e846fc..5658fc2028a7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6467,17 +6467,6 @@ with pkgs;
 
   libskk = callPackage ../development/libraries/libskk { };
 
-  mozc-ut = mozc.override { dictionaries = [
-    mozcdic-ut-alt-cannadic
-    mozcdic-ut-edict2
-    mozcdic-ut-jawiki
-    mozcdic-ut-neologd
-    mozcdic-ut-personal-names
-    mozcdic-ut-place-names
-    mozcdic-ut-skk-jisyo
-    mozcdic-ut-sudachidict
-  ]; };
-
   m17-cxx-demod = callPackage ../applications/radio/m17-cxx-demod { };
 
   m17n_db = callPackage ../tools/inputmethods/m17n-db { };
