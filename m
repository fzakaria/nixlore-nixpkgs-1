From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ineffassign: move to by-name
Date: Tue, 22 Oct 2024 03:54:59 +0000
Message-ID: <350398.patch.1f39a95faf28@nixpkgs.nixlore.dev>
In-Reply-To: <350398@nixpkgs.nixlore.dev>
References: <350398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350398/commits/1f39a95faf285680bfcf9b8f08c641d16639b303
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/ineffassign/package.nix       | 32 +++++++++++++++++++
 .../development/tools/ineffassign/default.nix | 32 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 32 insertions(+), 34 deletions(-)
 create mode 100644 pkgs/by-name/in/ineffassign/package.nix
 delete mode 100644 pkgs/development/tools/ineffassign/default.nix

diff --git a/pkgs/by-name/in/ineffassign/package.nix b/pkgs/by-name/in/ineffassign/package.nix
new file mode 100644
index 000000000000..0febc4db51e7
--- /dev/null
+++ b/pkgs/by-name/in/ineffassign/package.nix
@@ -0,0 +1,32 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, go
+}:
+
+buildGoModule rec {
+  pname = "ineffassign";
+  version = "unstable-2021-09-04";
+  rev = "4cc7213b9bc8b868b2990c372f6fa057fa88b91c";
+
+  src = fetchFromGitHub {
+    owner = "gordonklaus";
+    repo = "ineffassign";
+    inherit rev;
+    sha256 = "sha256-XLXANN9TOmrNOixWtlqnIC27u+0TW2P3s9MyeyVUcAQ=";
+  };
+
+  vendorHash = "sha256-QTgWicN2m2ughtLsEBMaQWfpDbmbL0nS5qaIKF3mTJM=";
+
+  allowGoReference = true;
+
+  nativeCheckInputs = [ go ];
+
+  meta = with lib; {
+    description = "Detect ineffectual assignments in Go code";
+    mainProgram = "ineffassign";
+    homepage = "https://github.com/gordonklaus/ineffassign";
+    license = licenses.mit;
+    maintainers = with maintainers; [ kalbasit ];
+  };
+}
diff --git a/pkgs/development/tools/ineffassign/default.nix b/pkgs/development/tools/ineffassign/default.nix
deleted file mode 100644
index 0febc4db51e7..000000000000
--- a/pkgs/development/tools/ineffassign/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, go
-}:
-
-buildGoModule rec {
-  pname = "ineffassign";
-  version = "unstable-2021-09-04";
-  rev = "4cc7213b9bc8b868b2990c372f6fa057fa88b91c";
-
-  src = fetchFromGitHub {
-    owner = "gordonklaus";
-    repo = "ineffassign";
-    inherit rev;
-    sha256 = "sha256-XLXANN9TOmrNOixWtlqnIC27u+0TW2P3s9MyeyVUcAQ=";
-  };
-
-  vendorHash = "sha256-QTgWicN2m2ughtLsEBMaQWfpDbmbL0nS5qaIKF3mTJM=";
-
-  allowGoReference = true;
-
-  nativeCheckInputs = [ go ];
-
-  meta = with lib; {
-    description = "Detect ineffectual assignments in Go code";
-    mainProgram = "ineffassign";
-    homepage = "https://github.com/gordonklaus/ineffassign";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kalbasit ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0557a51ad6cf..ee4ac7f854cb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20270,8 +20270,6 @@ with pkgs;
 
   impy = callPackage ../development/libraries/impy { };
 
-  ineffassign = callPackage ../development/tools/ineffassign { };
-
   ijs = callPackage ../development/libraries/ijs { };
 
   itktcl  = callPackage ../development/libraries/itktcl { };
