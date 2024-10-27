From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gortr: migrate to by-name
Date: Sun, 27 Oct 2024 09:58:53 +0000
Message-ID: <351612.patch.fbc0b893e64f@nixpkgs.nixlore.dev>
In-Reply-To: <351612@nixpkgs.nixlore.dev>
References: <351612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351612/commits/fbc0b893e64fa55c3373326fdfa129b6b51abfb3
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gortr/package.nix | 32 +++++++++++++++++++++++++++++++
 pkgs/servers/gortr/default.nix    | 32 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/go/gortr/package.nix
 delete mode 100644 pkgs/servers/gortr/default.nix

diff --git a/pkgs/by-name/go/gortr/package.nix b/pkgs/by-name/go/gortr/package.nix
new file mode 100644
index 000000000000..4bdc522e6278
--- /dev/null
+++ b/pkgs/by-name/go/gortr/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "gortr";
+  version = "0.15.0";
+
+  src = fetchFromGitHub {
+    owner = "cloudflare";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-W6+zCLPcORGcRJF0F6/LRPap4SNVn/oKGs21T4nSNO0=";
+  };
+
+  vendorHash = null;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X=main.version=${version}"
+  ];
+
+  meta = {
+    description = "RPKI-to-Router server used at Cloudflare";
+    homepage = "https://github.com/cloudflare/gortr/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ stv0g ];
+  };
+}
diff --git a/pkgs/servers/gortr/default.nix b/pkgs/servers/gortr/default.nix
deleted file mode 100644
index 205d631b1e5a..000000000000
--- a/pkgs/servers/gortr/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-}:
-
-buildGoModule rec {
-  pname = "gortr";
-  version = "0.15.0";
-
-  src = fetchFromGitHub {
-    owner = "cloudflare";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-W6+zCLPcORGcRJF0F6/LRPap4SNVn/oKGs21T4nSNO0=";
-  };
-
-  vendorHash = null;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X=main.version=${version}"
-  ];
-
-  meta = with lib; {
-    description = "RPKI-to-Router server used at Cloudflare";
-    homepage = "https://github.com/cloudflare/gortr/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ stv0g ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 46bc00824633..43205835a6cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38401,8 +38401,6 @@ with pkgs;
 
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
-  gortr = callPackage ../servers/gortr { };
-
   stayrtr = callPackage ../servers/stayrtr { };
 
   sunshine = callPackage ../servers/sunshine { };
