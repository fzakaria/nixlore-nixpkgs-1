From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/35] nar-serve: move to by-name
Date: Thu, 25 Jul 2024 20:39:42 +0000
Message-ID: <329997.patch.7266ad59cea0@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/7266ad59cea0683d4e336bc9b3e7b9460d664d55
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nar-serve/package.nix | 27 +++++++++++++++++++++++++++
 pkgs/tools/nix/nar-serve/default.nix  | 27 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 27 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/na/nar-serve/package.nix
 delete mode 100644 pkgs/tools/nix/nar-serve/default.nix

diff --git a/pkgs/by-name/na/nar-serve/package.nix b/pkgs/by-name/na/nar-serve/package.nix
new file mode 100644
index 000000000000..98e480d4fdb9
--- /dev/null
+++ b/pkgs/by-name/na/nar-serve/package.nix
@@ -0,0 +1,27 @@
+{ buildGoModule
+, fetchFromGitHub
+, lib
+}:
+buildGoModule rec {
+  pname = "nar-serve";
+  version = "0.6.1";
+
+  src = fetchFromGitHub {
+    owner = "numtide";
+    repo = "nar-serve";
+    rev = "v${version}";
+    hash = "sha256-cSOYHYJJEGzFtkD4mjTmYBiM9CaWKt64xgV/JeNHpfM=";
+  };
+
+  vendorHash = "sha256-RpjLs4+9abbbysYAlPDUXBLe1cz4Lp+QmR1yv+LpYwQ=";
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Serve NAR file contents via HTTP";
+    mainProgram = "nar-serve";
+    homepage = "https://github.com/numtide/nar-serve";
+    license = licenses.mit;
+    maintainers = with maintainers; [ rizary zimbatm ];
+  };
+}
diff --git a/pkgs/tools/nix/nar-serve/default.nix b/pkgs/tools/nix/nar-serve/default.nix
deleted file mode 100644
index 98e480d4fdb9..000000000000
--- a/pkgs/tools/nix/nar-serve/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-}:
-buildGoModule rec {
-  pname = "nar-serve";
-  version = "0.6.1";
-
-  src = fetchFromGitHub {
-    owner = "numtide";
-    repo = "nar-serve";
-    rev = "v${version}";
-    hash = "sha256-cSOYHYJJEGzFtkD4mjTmYBiM9CaWKt64xgV/JeNHpfM=";
-  };
-
-  vendorHash = "sha256-RpjLs4+9abbbysYAlPDUXBLe1cz4Lp+QmR1yv+LpYwQ=";
-
-  doCheck = false;
-
-  meta = with lib; {
-    description = "Serve NAR file contents via HTTP";
-    mainProgram = "nar-serve";
-    homepage = "https://github.com/numtide/nar-serve";
-    license = licenses.mit;
-    maintainers = with maintainers; [ rizary zimbatm ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6ccc8e840321..7f747384b2c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38869,8 +38869,6 @@ with pkgs;
 
   narrowlink = callPackage ../tools/networking/narrowlink { };
 
-  nar-serve = callPackage ../tools/nix/nar-serve { };
-
   neo = callPackage ../applications/misc/neo { };
 
   networkd-dispatcher = callPackage ../tools/networking/networkd-dispatcher { };
