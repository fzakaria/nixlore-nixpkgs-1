From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lefthook: migrate to by-name
Date: Fri, 24 Nov 2023 18:36:02 +0000
Message-ID: <269692.patch.6fa111113297@nixpkgs.nixlore.dev>
In-Reply-To: <269692@nixpkgs.nixlore.dev>
References: <269692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269692/commits/6fa111113297b6a39461e0b199f907e8a00e3817
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/lefthook/default.nix   | 44 -------------------
 pkgs/by-name/le/lefthook/package.nix          | 44 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/version-management/lefthook/default.nix
 create mode 100644 pkgs/by-name/le/lefthook/package.nix

diff --git a/pkgs/applications/version-management/lefthook/default.nix b/pkgs/applications/version-management/lefthook/default.nix
deleted file mode 100644
index 877f69ccbf2c..000000000000
--- a/pkgs/applications/version-management/lefthook/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{ lib
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-}:
-
-let
-  pname = "lefthook";
-  version = "1.5.3";
-in
-buildGoModule rec {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "evilmartians";
-    repo = "lefthook";
-    rev = "v${version}";
-    hash = "sha256-pC6kEDOXNcuMfDvXomPZVMWpS/aHR4P4pIhqNkXAGuc=";
-  };
-
-  vendorHash = "sha256-/VLS7+nPERjIU7V2CzqXH69Z3/y+GKZbAFn+KcRKRuA=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  ldflags = [ "-s" "-w" ];
-
-  doCheck = false;
-
-  postInstall = ''
-    installShellCompletion --cmd lefthook \
-      --bash <($out/bin/lefthook completion bash) \
-      --fish <($out/bin/lefthook completion fish) \
-      --zsh <($out/bin/lefthook completion zsh)
-  '';
-
-  meta = {
-    description = "Fast and powerful Git hooks manager for any type of projects";
-    homepage = "https://github.com/evilmartians/lefthook";
-    changelog = "https://github.com/evilmartians/lefthook/raw/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    mainProgram = "lefthook";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-  };
-}
diff --git a/pkgs/by-name/le/lefthook/package.nix b/pkgs/by-name/le/lefthook/package.nix
new file mode 100644
index 000000000000..877f69ccbf2c
--- /dev/null
+++ b/pkgs/by-name/le/lefthook/package.nix
@@ -0,0 +1,44 @@
+{ lib
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+}:
+
+let
+  pname = "lefthook";
+  version = "1.5.3";
+in
+buildGoModule rec {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "evilmartians";
+    repo = "lefthook";
+    rev = "v${version}";
+    hash = "sha256-pC6kEDOXNcuMfDvXomPZVMWpS/aHR4P4pIhqNkXAGuc=";
+  };
+
+  vendorHash = "sha256-/VLS7+nPERjIU7V2CzqXH69Z3/y+GKZbAFn+KcRKRuA=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [ "-s" "-w" ];
+
+  doCheck = false;
+
+  postInstall = ''
+    installShellCompletion --cmd lefthook \
+      --bash <($out/bin/lefthook completion bash) \
+      --fish <($out/bin/lefthook completion fish) \
+      --zsh <($out/bin/lefthook completion zsh)
+  '';
+
+  meta = {
+    description = "Fast and powerful Git hooks manager for any type of projects";
+    homepage = "https://github.com/evilmartians/lefthook";
+    changelog = "https://github.com/evilmartians/lefthook/raw/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    mainProgram = "lefthook";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 434166227783..c0ca7145eb7b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2533,8 +2533,6 @@ with pkgs;
     buildGoModule = buildGo120Module;
   };
 
-  lefthook = callPackage ../applications/version-management/lefthook { };
-
   legit = callPackage ../applications/version-management/legit { };
 
   legit-web = callPackage ../applications/version-management/legit-web { };
