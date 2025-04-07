From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.foundationdb: init 7.3.42
Date: Mon, 07 Apr 2025 11:30:50 +0000
Message-ID: <396805.patch.c4ac0aeb7036@nixpkgs.nixlore.dev>
In-Reply-To: <396805@nixpkgs.nixlore.dev>
References: <396805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396805/commits/c4ac0aeb7036cbd89d4e7bb77d6fb916716d3e1b
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/foundationdb/default.nix   | 27 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +--
 2 files changed, 29 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/foundationdb/default.nix

diff --git a/pkgs/development/python-modules/foundationdb/default.nix b/pkgs/development/python-modules/foundationdb/default.nix
new file mode 100644
index 000000000000..56d0b7eb9e02
--- /dev/null
+++ b/pkgs/development/python-modules/foundationdb/default.nix
@@ -0,0 +1,27 @@
+{
+  buildPythonPackage,
+  lib,
+  foundationdb,
+}:
+
+buildPythonPackage {
+  pname = "foundationdb";
+  version = foundationdb.version;
+
+  src = foundationdb.pythonsrc;
+  unpackCmd = "tar xf $curSrc";
+
+  patchPhase = ''
+    substituteInPlace ./fdb/impl.py \
+      --replace libfdb_c.so "${foundationdb.lib}/lib/libfdb_c.so"
+  '';
+
+  doCheck = false;
+
+  meta = {
+    description = "Python bindings for FoundationDB";
+    homepage = "https://www.foundationdb.org";
+    license = with lib.licenses; [ asl20 ];
+    maintainers = with lib.maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adb6667984aa..c35cf987efd7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5166,8 +5166,8 @@ self: super: with self; {
 
   fortiosapi = callPackage ../development/python-modules/fortiosapi { };
 
-  foundationdb73 = callPackage ../servers/foundationdb/python.nix {
-    foundationdb = pkgs.foundationdb73;
+  foundationdb = callPackage ../development/python-modules/foundationdb {
+    inherit (pkgs) foundationdb;
   };
 
   fountains = callPackage ../development/python-modules/fountains { };
