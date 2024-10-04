From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] agebox: move to by-name
Date: Fri, 04 Oct 2024 11:59:30 +0000
Message-ID: <346416.patch.0bd28ed1e560@nixpkgs.nixlore.dev>
In-Reply-To: <346416@nixpkgs.nixlore.dev>
References: <346416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346416/commits/0bd28ed1e560fcecc53078c12af979ca18534c15
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/ag/agebox/package.nix     | 35 ++++++++++++++++++++++++++
 pkgs/tools/security/agebox/default.nix | 35 --------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ag/agebox/package.nix
 delete mode 100644 pkgs/tools/security/agebox/default.nix

diff --git a/pkgs/by-name/ag/agebox/package.nix b/pkgs/by-name/ag/agebox/package.nix
new file mode 100644
index 000000000000..3f9d73063ac2
--- /dev/null
+++ b/pkgs/by-name/ag/agebox/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  # Required based on 'go' directive in go.mod,
+  # remove when Go in nixpkgs defaults to 1.23 or later.
+  buildGo123Module,
+  fetchFromGitHub,
+}:
+
+buildGo123Module rec {
+  pname = "agebox";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "slok";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-RtFa7k+tw0hyf7bYm51aIxptaD4uOH6/3WDjeoWEEKA=";
+  };
+
+  vendorHash = "sha256-57YbYDvRYOzQATEFpAuGzQzOYNY8n5LUrcu8jhjSiNI=";
+
+  ldflags = [
+    "-s"
+    "-X main.Version=${version}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/slok/agebox";
+    changelog = "https://github.com/slok/agebox/releases/tag/v${version}";
+    description = "Age based repository file encryption gitops tool";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ lesuisse ];
+    mainProgram = "agebox";
+  };
+}
diff --git a/pkgs/tools/security/agebox/default.nix b/pkgs/tools/security/agebox/default.nix
deleted file mode 100644
index 3f9d73063ac2..000000000000
--- a/pkgs/tools/security/agebox/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  # Required based on 'go' directive in go.mod,
-  # remove when Go in nixpkgs defaults to 1.23 or later.
-  buildGo123Module,
-  fetchFromGitHub,
-}:
-
-buildGo123Module rec {
-  pname = "agebox";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "slok";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-RtFa7k+tw0hyf7bYm51aIxptaD4uOH6/3WDjeoWEEKA=";
-  };
-
-  vendorHash = "sha256-57YbYDvRYOzQATEFpAuGzQzOYNY8n5LUrcu8jhjSiNI=";
-
-  ldflags = [
-    "-s"
-    "-X main.Version=${version}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/slok/agebox";
-    changelog = "https://github.com/slok/agebox/releases/tag/v${version}";
-    description = "Age based repository file encryption gitops tool";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ lesuisse ];
-    mainProgram = "agebox";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index be6362ccd0c8..9afca4a121b2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6570,8 +6570,6 @@ with pkgs;
 
   age = callPackage ../tools/security/age { };
 
-  agebox = callPackage ../tools/security/agebox { };
-
   age-plugin-ledger = callPackage ../tools/security/age-plugin-ledger {
     inherit (darwin.apple_sdk.frameworks) AppKit;
   };
