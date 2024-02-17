From: "Leonie Marcy Vack" <dev@lgcl.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isabelle: fix permissions of file copied from store
Date: Sat, 17 Feb 2024 17:29:00 +0000
Message-ID: <289575.patch.6f4f359b6354@nixpkgs.nixlore.dev>
In-Reply-To: <289575@nixpkgs.nixlore.dev>
References: <289575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289575/commits/6f4f359b6354cbb87d908aa62e32bfbcf7418649
X-GitHub-Login: LogicalOverflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isabelle copies files from the store and then edits them when building
documents. Because the copied files keep the read-only permissions from the
store, this results in errors. To work around the issues, this commit adds a
patch that simply marks all files copied as writable by the owner.
---
 .../is/isabelle/fix-copied-permissions.patch        | 12 ++++++++++++
 pkgs/by-name/is/isabelle/package.nix                | 13 ++++++++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/is/isabelle/fix-copied-permissions.patch

diff --git a/pkgs/by-name/is/isabelle/fix-copied-permissions.patch b/pkgs/by-name/is/isabelle/fix-copied-permissions.patch
new file mode 100644
index 000000000000..b5f96119839b
--- /dev/null
+++ b/pkgs/by-name/is/isabelle/fix-copied-permissions.patch
@@ -0,0 +1,12 @@
+diff --git a/src/Pure/System/isabelle_system.scala b/src/Pure/System/isabelle_system.scala
+index 687014f..9b211a2 100644
+--- a/src/Pure/System/isabelle_system.scala
++++ b/src/Pure/System/isabelle_system.scala
+@@ -215,6 +215,7 @@ object Isabelle_System {
+         Files.copy(src.toPath, target.toPath,
+           StandardCopyOption.COPY_ATTRIBUTES,
+           StandardCopyOption.REPLACE_EXISTING)
++        target.setWritable(true)
+       }
+       catch {
+         case ERROR(msg) =>
diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
index 21edd614080b..7725abefc1e4 100644
--- a/pkgs/by-name/is/isabelle/package.nix
+++ b/pkgs/by-name/is/isabelle/package.nix
@@ -77,6 +77,12 @@ stdenv.mkDerivation (finalAttrs: {
         hash = "sha256-p/Hp+7J5gJy5s6BVD5Ma1Mu2OS53I8BS7gKSOYYB0PE=";
       };
 
+  patches = [
+    # Make "isabelle build" work when generating documents
+    # See: https://github.com/NixOS/nixpkgs/issues/289529
+    ./fix-copied-permissions.patch
+  ];
+
   nativeBuildInputs = [ java ];
 
   buildInputs = [
@@ -246,7 +252,12 @@ stdenv.mkDerivation (finalAttrs: {
       maintainers.jwiegley
       maintainers.jvanbruegge
     ];
-    platforms = platforms.unix;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
   };
 
   passthru.withComponents =
