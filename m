From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] templ: move to `pkgs/by-name`
Date: Sat, 13 Apr 2024 16:46:53 +0000
Message-ID: <303866.patch.2e1cafdad3fb@nixpkgs.nixlore.dev>
In-Reply-To: <303866@nixpkgs.nixlore.dev>
References: <303866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303866/commits/2e1cafdad3fbb14ad1120f20871b9eeb1705e795
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/templ/package.nix        | 36 ++++++++++++++++++++++++
 pkgs/development/tools/templ/default.nix | 36 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/te/templ/package.nix
 delete mode 100644 pkgs/development/tools/templ/default.nix

diff --git a/pkgs/by-name/te/templ/package.nix b/pkgs/by-name/te/templ/package.nix
new file mode 100644
index 000000000000..f3442c0de4fb
--- /dev/null
+++ b/pkgs/by-name/te/templ/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+}:
+
+buildGoModule rec {
+  pname = "templ";
+  version = "0.2.663";
+
+  src = fetchFromGitHub {
+    owner = "a-h";
+    repo = "templ";
+    rev = "v${version}";
+    hash = "sha256-TU8QG6OmUzSNDAX9W0Ntmz5cucLqVQeTskfnJbm/YM0=";
+  };
+
+  vendorHash = "sha256-Upd5Wq4ajsyOMDiAWS2g2iNO1sm1XJc43AFQLIo5eDM=";
+
+  subPackages = [ "cmd/templ" ];
+
+  CGO_ENABLED = 0;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-extldflags -static"
+  ];
+
+  meta = {
+    description = "A language for writing HTML user interfaces in Go";
+    homepage = "https://github.com/a-h/templ";
+    license = lib.licenses.mit;
+    mainProgram = "templ";
+    maintainers = with lib.maintainers; [ luleyleo ];
+  };
+}
diff --git a/pkgs/development/tools/templ/default.nix b/pkgs/development/tools/templ/default.nix
deleted file mode 100644
index d4380a959609..000000000000
--- a/pkgs/development/tools/templ/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-}:
-
-buildGoModule rec {
-  pname = "templ";
-  version = "0.2.663";
-
-  subPackages = [ "cmd/templ" ];
-
-  CGO_ENABLED = 0;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-extldflags -static"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "a-h";
-    repo = "templ";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-TU8QG6OmUzSNDAX9W0Ntmz5cucLqVQeTskfnJbm/YM0=";
-  };
-
-  vendorHash = "sha256-Upd5Wq4ajsyOMDiAWS2g2iNO1sm1XJc43AFQLIo5eDM=";
-
-  meta = with lib; {
-    description = "A language for writing HTML user interfaces in Go";
-    homepage = "https://templ.guide/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ luleyleo ];
-    mainProgram = "templ";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6e6d9754569..cfe8fd14346d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -29531,8 +29531,6 @@ with pkgs;
 
   template-glib = callPackage ../development/libraries/template-glib { };
 
-  templ = callPackage ../development/tools/templ { };
-
   tempora_lgc = callPackage ../data/fonts/tempora-lgc { };
 
   tenderness = callPackage ../data/fonts/tenderness { };
