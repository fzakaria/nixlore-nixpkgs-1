From: =?utf-8?q?Stanis=C5=82aw_Pitucha?= <git@viraptor.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codespelunker: migrate to by-name
Date: Tue, 17 Oct 2023 04:14:30 +0000
Message-ID: <261557.patch.9ee7f4b58a70@nixpkgs.nixlore.dev>
In-Reply-To: <261557@nixpkgs.nixlore.dev>
References: <261557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261557/commits/9ee7f4b58a7090536141854c9fc70410a6e37dde
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codespelunker/package.nix     | 25 +++++++++++++++++++
 .../tools/codespelunker/default.nix           | 25 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 25 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/by-name/co/codespelunker/package.nix
 delete mode 100644 pkgs/development/tools/codespelunker/default.nix

diff --git a/pkgs/by-name/co/codespelunker/package.nix b/pkgs/by-name/co/codespelunker/package.nix
new file mode 100644
index 000000000000..28d031d2b036
--- /dev/null
+++ b/pkgs/by-name/co/codespelunker/package.nix
@@ -0,0 +1,25 @@
+{ lib, buildGoModule, fetchFromGitHub }:
+
+buildGoModule rec {
+  pname = "codespelunker";
+  version = "1.4.0";
+
+  src = fetchFromGitHub {
+    owner = "boyter";
+    repo = "cs";
+    rev = "v${version}";
+    hash = "sha256-FZf3aRozpXWTRDrNDRxb1dGBXiLVEYOUd8a/hqzThps=";
+  };
+
+  vendorHash = null;
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "A command code search tool";
+    homepage = "https://github.com/boyter/cs";
+    license = with licenses; [ mit unlicense ];
+    maintainers = with maintainers; [ viraptor ];
+    mainProgram = "cs";
+  };
+}
diff --git a/pkgs/development/tools/codespelunker/default.nix b/pkgs/development/tools/codespelunker/default.nix
deleted file mode 100644
index 28d031d2b036..000000000000
--- a/pkgs/development/tools/codespelunker/default.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, buildGoModule, fetchFromGitHub }:
-
-buildGoModule rec {
-  pname = "codespelunker";
-  version = "1.4.0";
-
-  src = fetchFromGitHub {
-    owner = "boyter";
-    repo = "cs";
-    rev = "v${version}";
-    hash = "sha256-FZf3aRozpXWTRDrNDRxb1dGBXiLVEYOUd8a/hqzThps=";
-  };
-
-  vendorHash = null;
-
-  subPackages = [ "." ];
-
-  meta = with lib; {
-    description = "A command code search tool";
-    homepage = "https://github.com/boyter/cs";
-    license = with licenses; [ mit unlicense ];
-    maintainers = with maintainers; [ viraptor ];
-    mainProgram = "cs";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6441e432e539..953826fe5d8f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18879,8 +18879,6 @@ with pkgs;
 
   coder = callPackage ../development/tools/coder { };
 
-  codespelunker = callPackage ../development/tools/codespelunker { };
-
   compile-daemon = callPackage ../development/tools/compile-daemon { };
 
   complexity = callPackage ../development/tools/misc/complexity { };
