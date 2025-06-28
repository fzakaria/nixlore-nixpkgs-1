From: "Wolfgang Meier" <womeier@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] init rocqPackages.parseque at 0.3.0
Date: Sat, 28 Jun 2025 11:06:30 +0000
Message-ID: <420742.patch.b333cdb311f5@nixpkgs.nixlore.dev>
In-Reply-To: <420742@nixpkgs.nixlore.dev>
References: <420742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420742/commits/b333cdb311f5ef33a079d847895877c12b441964
X-GitHub-Login: womeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rocq-modules/parseque/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/rocq-packages.nix              |  1 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/development/rocq-modules/parseque/default.nix

diff --git a/pkgs/development/rocq-modules/parseque/default.nix b/pkgs/development/rocq-modules/parseque/default.nix
new file mode 100644
index 000000000000..415ba2bc4d06
--- /dev/null
+++ b/pkgs/development/rocq-modules/parseque/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  mkRocqDerivation,
+  which,
+  stdlib,
+  rocq-core,
+  version ? null,
+}:
+
+with lib;
+mkRocqDerivation {
+  pname = "parseque";
+  repo = "parseque";
+  owner = "rocq-community";
+
+  inherit version;
+  defaultVersion =
+    with versions;
+    switch
+      [ rocq-core.rocq-version ]
+      [
+        {
+          cases = [ (range "9.0" "9.0") ];
+          out = "0.3.0";
+        }
+      ]
+      null;
+
+  release."0.3.0".sha256 = "sha256-W2eenv5Q421eVn2ubbninFmmdT875f3w/Zs7yGHUKP4=";
+
+  propagatedBuildInputs = [ stdlib ];
+
+  releaseRev = v: "v${v}";
+
+  meta = {
+    description = "Total parser combinators in Rocq";
+    maintainers = with maintainers; [ womeier ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/top-level/rocq-packages.nix b/pkgs/top-level/rocq-packages.nix
index 25da5b7ac389..69a10c64bcd8 100644
--- a/pkgs/top-level/rocq-packages.nix
+++ b/pkgs/top-level/rocq-packages.nix
@@ -38,6 +38,7 @@ let
 
       bignums = callPackage ../development/rocq-modules/bignums { };
       hierarchy-builder = callPackage ../development/rocq-modules/hierarchy-builder { };
+      parseque = callPackage ../development/rocq-modules/parseque { };
       rocq-elpi = callPackage ../development/rocq-modules/rocq-elpi { };
       stdlib = callPackage ../development/rocq-modules/stdlib { };
 
