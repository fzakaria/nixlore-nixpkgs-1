From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.foundationdb: init 7.3.42
Date: Mon, 03 Feb 2025 12:45:07 +0000
Message-ID: <379091.patch.0317394512b5@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091/commits/0317394512b53bf91cb21fecad74265ec079f809
X-GitHub-Login: siriobalmelli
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
index 155c29d3b09a..a64fb4864b56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5187,8 +5187,8 @@ self: super: with self; {
 
   fortiosapi = callPackage ../development/python-modules/fortiosapi { };
 
-  foundationdb73 = callPackage ../servers/foundationdb/python.nix {
-    foundationdb = pkgs.foundationdb73;
+  foundationdb = callPackage ../development/python-modules/foundationdb {
+    inherit (pkgs) foundationdb;
   };
 
   fountains = callPackage ../development/python-modules/fountains { };
