From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gotestsum: move to by-name
Date: Mon, 30 Sep 2024 08:44:16 +0000
Message-ID: <345462.patch.b1ecd48774d0@nixpkgs.nixlore.dev>
In-Reply-To: <345462@nixpkgs.nixlore.dev>
References: <345462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345462/commits/b1ecd48774d081c17a8d3b3a9898a52c95b4bbfe
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotestsum/package.nix        | 41 ++++++++++++++++++++
 pkgs/development/tools/gotestsum/default.nix | 41 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 41 insertions(+), 43 deletions(-)
 create mode 100644 pkgs/by-name/go/gotestsum/package.nix
 delete mode 100644 pkgs/development/tools/gotestsum/default.nix

diff --git a/pkgs/by-name/go/gotestsum/package.nix b/pkgs/by-name/go/gotestsum/package.nix
new file mode 100644
index 000000000000..5bb515592e57
--- /dev/null
+++ b/pkgs/by-name/go/gotestsum/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+let
+  version = "1.11.0";
+in
+buildGoModule {
+  pname = "gotestsum";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "gotestyourself";
+    repo = "gotestsum";
+    rev = "v${version}";
+    hash = "sha256-Sq0ejnX7AJoPf3deBge8PMOq1NlMbw+Ljn145C5MQ+s=";
+  };
+
+  vendorHash = "sha256-zUqa6xlDV12ZV4N6+EZ7fLPsL8U+GB7boQ0qG9egvm0=";
+
+  doCheck = false;
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X gotest.tools/gotestsum/cmd.version=${version}"
+  ];
+
+  subPackages = [ "." ];
+
+  meta = {
+    homepage = "https://github.com/gotestyourself/gotestsum";
+    changelog = "https://github.com/gotestyourself/gotestsum/releases/tag/v${version}";
+    description = "Human friendly `go test` runner";
+    mainProgram = "gotestsum";
+    platforms = with lib.platforms; linux ++ darwin;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ isabelroses ];
+  };
+}
diff --git a/pkgs/development/tools/gotestsum/default.nix b/pkgs/development/tools/gotestsum/default.nix
deleted file mode 100644
index 5bb515592e57..000000000000
--- a/pkgs/development/tools/gotestsum/default.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildGoModule,
-}:
-let
-  version = "1.11.0";
-in
-buildGoModule {
-  pname = "gotestsum";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "gotestyourself";
-    repo = "gotestsum";
-    rev = "v${version}";
-    hash = "sha256-Sq0ejnX7AJoPf3deBge8PMOq1NlMbw+Ljn145C5MQ+s=";
-  };
-
-  vendorHash = "sha256-zUqa6xlDV12ZV4N6+EZ7fLPsL8U+GB7boQ0qG9egvm0=";
-
-  doCheck = false;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X gotest.tools/gotestsum/cmd.version=${version}"
-  ];
-
-  subPackages = [ "." ];
-
-  meta = {
-    homepage = "https://github.com/gotestyourself/gotestsum";
-    changelog = "https://github.com/gotestyourself/gotestsum/releases/tag/v${version}";
-    description = "Human friendly `go test` runner";
-    mainProgram = "gotestsum";
-    platforms = with lib.platforms; linux ++ darwin;
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ isabelroses ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b79143c50a5f..112662a4b5d5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26423,8 +26423,6 @@ with pkgs;
 
   gotests = callPackage ../development/tools/gotests { };
 
-  gotestsum = callPackage ../development/tools/gotestsum { };
-
   gqlgenc = callPackage ../development/tools/gqlgenc { };
 
   impl = callPackage ../development/tools/impl { };
