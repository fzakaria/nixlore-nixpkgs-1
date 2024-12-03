From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gotestwaf: move to pkgs/by-name
Date: Tue, 03 Dec 2024 10:30:32 +0000
Message-ID: <361415.patch.dc28b5b21f65@nixpkgs.nixlore.dev>
In-Reply-To: <361415@nixpkgs.nixlore.dev>
References: <361415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361415/commits/dc28b5b21f65db8e403683d08448037224f51c7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotestwaf/package.nix     | 44 +++++++++++++++++++++++
 pkgs/tools/security/gotestwaf/default.nix | 44 -----------------------
 pkgs/top-level/all-packages.nix           |  4 ---
 3 files changed, 44 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/go/gotestwaf/package.nix
 delete mode 100644 pkgs/tools/security/gotestwaf/default.nix

diff --git a/pkgs/by-name/go/gotestwaf/package.nix b/pkgs/by-name/go/gotestwaf/package.nix
new file mode 100644
index 000000000000..747ee15bf070
--- /dev/null
+++ b/pkgs/by-name/go/gotestwaf/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+buildGoModule rec {
+  pname = "gotestwaf";
+  version = "0.5.6";
+
+  src = fetchFromGitHub {
+    owner = "wallarm";
+    repo = "gotestwaf";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bZ8cNREPUgIO7lJg0WBtc9qvkDUnfqtFNi612Ctcxo8=";
+  };
+
+  vendorHash = "sha256-mPqCphweDF9RQibdjTaXXfXdO8NENHVMdIPxrJEw2g4=";
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  ldflags = [
+    "-w"
+    "-s"
+    "-X=github.com/wallarm/gotestwaf/internal/version.Version=v${version}"
+  ];
+
+  # Tests require network access
+  doCheck = false;
+
+  doInstallCheck = true;
+
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = with lib; {
+    description = "Tool for API and OWASP attack simulation";
+    homepage = "https://github.com/wallarm/gotestwaf";
+    changelog = "https://github.com/wallarm/gotestwaf/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [ fab ];
+    mainProgram = "gotestwaf";
+  };
+}
diff --git a/pkgs/tools/security/gotestwaf/default.nix b/pkgs/tools/security/gotestwaf/default.nix
deleted file mode 100644
index 747ee15bf070..000000000000
--- a/pkgs/tools/security/gotestwaf/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
-
-buildGoModule rec {
-  pname = "gotestwaf";
-  version = "0.5.6";
-
-  src = fetchFromGitHub {
-    owner = "wallarm";
-    repo = "gotestwaf";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-bZ8cNREPUgIO7lJg0WBtc9qvkDUnfqtFNi612Ctcxo8=";
-  };
-
-  vendorHash = "sha256-mPqCphweDF9RQibdjTaXXfXdO8NENHVMdIPxrJEw2g4=";
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  ldflags = [
-    "-w"
-    "-s"
-    "-X=github.com/wallarm/gotestwaf/internal/version.Version=v${version}"
-  ];
-
-  # Tests require network access
-  doCheck = false;
-
-  doInstallCheck = true;
-
-  versionCheckProgramArg = [ "--version" ];
-
-  meta = with lib; {
-    description = "Tool for API and OWASP attack simulation";
-    homepage = "https://github.com/wallarm/gotestwaf";
-    changelog = "https://github.com/wallarm/gotestwaf/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
-    mainProgram = "gotestwaf";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6d18c1a3849..e64d1fa48f1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18152,10 +18152,6 @@ with pkgs;
     binutils-arm-embedded = pkgsCross.arm-embedded.buildPackages.binutils;
   };
 
-  gotestwaf = callPackage ../tools/security/gotestwaf {
-    buildGoModule = buildGo123Module;
-  };
-
   gotrue = callPackage ../tools/security/gotrue { };
 
   gotrue-supabase = callPackage ../tools/security/gotrue/supabase.nix { };
