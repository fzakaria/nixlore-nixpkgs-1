From: "luftmensch-luftmensch" <valentinobocchetti59@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] woodpecker-pipeline-transform: move to pkgs/by-name
Date: Tue, 11 Jun 2024 09:36:15 +0000
Message-ID: <319028.patch.d488acce882e@nixpkgs.nixlore.dev>
In-Reply-To: <319028@nixpkgs.nixlore.dev>
References: <319028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319028/commits/d488acce882e18b6e846797a252b0d11d0cc9597
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../woodpecker-pipeline-transform/package.nix | 31 +++++++++++++++++++
 .../woodpecker-pipeline-transform/default.nix | 31 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix
 delete mode 100644 pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix

diff --git a/pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix b/pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix
new file mode 100644
index 000000000000..eee03a11d923
--- /dev/null
+++ b/pkgs/by-name/wo/woodpecker-pipeline-transform/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitea,
+}:
+buildGoModule rec {
+  pname = "woodpecker-pipeline-transform";
+  version = "0.2.0";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "lafriks";
+    repo = "woodpecker-pipeline-transform";
+    rev = "v${version}";
+    sha256 = "sha256-ngtpWjbL/ccmKTNQdL3osduELYSxcOu5z5UtqclNNSY=";
+  };
+
+  vendorHash = "sha256-SZxFsn187UWZqaxwMDdzAmfpRLZSCIpbsAI1mAu7Z6w=";
+
+  meta = {
+    description = "Utility to convert different pipelines to Woodpecker CI pipelines";
+    changelog = "https://codeberg.org/lafriks/woodpecker-pipeline-transform/src/tag/v${version}";
+    homepage = "https://codeberg.org/lafriks/woodpecker-pipeline-transform";
+    license = lib.licenses.mit;
+    mainProgram = "pipeline-convert";
+    maintainers = with lib.maintainers; [
+      ambroisie
+      luftmensch-luftmensch
+    ];
+  };
+}
diff --git a/pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix b/pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix
deleted file mode 100644
index eee03a11d923..000000000000
--- a/pkgs/development/tools/continuous-integration/woodpecker-pipeline-transform/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitea,
-}:
-buildGoModule rec {
-  pname = "woodpecker-pipeline-transform";
-  version = "0.2.0";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "lafriks";
-    repo = "woodpecker-pipeline-transform";
-    rev = "v${version}";
-    sha256 = "sha256-ngtpWjbL/ccmKTNQdL3osduELYSxcOu5z5UtqclNNSY=";
-  };
-
-  vendorHash = "sha256-SZxFsn187UWZqaxwMDdzAmfpRLZSCIpbsAI1mAu7Z6w=";
-
-  meta = {
-    description = "Utility to convert different pipelines to Woodpecker CI pipelines";
-    changelog = "https://codeberg.org/lafriks/woodpecker-pipeline-transform/src/tag/v${version}";
-    homepage = "https://codeberg.org/lafriks/woodpecker-pipeline-transform";
-    license = lib.licenses.mit;
-    mainProgram = "pipeline-convert";
-    maintainers = with lib.maintainers; [
-      ambroisie
-      luftmensch-luftmensch
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a1ebe974ef93..79cdaf330d5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14240,8 +14240,6 @@ with pkgs;
 
   woodpecker-cli = callPackage ../development/tools/continuous-integration/woodpecker/cli.nix { };
 
-  woodpecker-pipeline-transform = callPackage ../development/tools/continuous-integration/woodpecker-pipeline-transform { };
-
   woodpecker-plugin-git = callPackage ../development/tools/continuous-integration/woodpecker-plugin-git { };
 
   woodpecker-server = callPackage ../development/tools/continuous-integration/woodpecker/server.nix { };
