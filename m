From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] phpactor: change maintainer & move to by-name
Date: Thu, 04 Apr 2024 06:40:51 +0000
Message-ID: <301456.patch.faaf19757973@nixpkgs.nixlore.dev>
In-Reply-To: <301456@nixpkgs.nixlore.dev>
References: <301456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301456/commits/faaf197579739319a9bb75927718cfc218118389
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/phpactor/package.nix        | 35 +++++++++++++++++++++
 pkgs/development/tools/phpactor/default.nix | 35 ---------------------
 pkgs/top-level/all-packages.nix             |  2 --
 3 files changed, 35 insertions(+), 37 deletions(-)
 create mode 100644 pkgs/by-name/ph/phpactor/package.nix
 delete mode 100644 pkgs/development/tools/phpactor/default.nix

diff --git a/pkgs/by-name/ph/phpactor/package.nix b/pkgs/by-name/ph/phpactor/package.nix
new file mode 100644
index 000000000000..80dc6f2e6f89
--- /dev/null
+++ b/pkgs/by-name/ph/phpactor/package.nix
@@ -0,0 +1,35 @@
+{ lib
+, fetchFromGitHub
+, installShellFiles
+, php
+}:
+
+php.buildComposerProject (finalAttrs: {
+  pname = "phpactor";
+  version = "2024.03.09.0";
+
+  src = fetchFromGitHub {
+    owner = "phpactor";
+    repo = "phpactor";
+    rev = finalAttrs.version;
+    hash = "sha256-1QPBq8S3mOkSackXyCuFdoxfAdUQaRuUfoOfKOGuiR0=";
+  };
+
+  vendorHash = "sha256-9YN+fy+AvNnF0Astrirpewjmh/bSINAhW9fLvN5HGGI=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installShellCompletion --cmd phpactor \
+      --bash <($out/bin/phpactor completion bash)
+  '';
+
+  meta = {
+    changelog = "https://github.com/phpactor/phpactor/releases/tag/${finalAttrs.version}";
+    description = "Mainly a PHP Language Server";
+    homepage = "https://github.com/phpactor/phpactor";
+    license = lib.licenses.mit;
+    mainProgram = "phpactor";
+    maintainers = [ lib.maintainers.patka ] ++ lib.teams.php.members;
+  };
+})
diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
deleted file mode 100644
index 554c23507184..000000000000
--- a/pkgs/development/tools/phpactor/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{ lib
-, fetchFromGitHub
-, installShellFiles
-, php
-}:
-
-php.buildComposerProject (finalAttrs: {
-  pname = "phpactor";
-  version = "2024.03.09.0";
-
-  src = fetchFromGitHub {
-    owner = "phpactor";
-    repo = "phpactor";
-    rev = finalAttrs.version;
-    hash = "sha256-1QPBq8S3mOkSackXyCuFdoxfAdUQaRuUfoOfKOGuiR0=";
-  };
-
-  vendorHash = "sha256-9YN+fy+AvNnF0Astrirpewjmh/bSINAhW9fLvN5HGGI=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall = ''
-    installShellCompletion --cmd phpactor \
-      --bash <($out/bin/phpactor completion bash)
-  '';
-
-  meta = {
-    changelog = "https://github.com/phpactor/phpactor/releases/tag/${finalAttrs.version}";
-    description = "Mainly a PHP Language Server";
-    homepage = "https://github.com/phpactor/phpactor";
-    license = lib.licenses.mit;
-    mainProgram = "phpactor";
-    maintainers = [ lib.maintainers.ryantm ] ++ lib.teams.php.members;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9629737b55dc..8b2358f9e072 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17592,8 +17592,6 @@ with pkgs;
   php81Extensions = recurseIntoAttrs php81.extensions;
   php81Packages = recurseIntoAttrs php81.packages;
 
-  phpactor = callPackage ../development/tools/phpactor { };
-
   picoc = callPackage ../development/interpreters/picoc { };
 
   picolisp = callPackage ../development/interpreters/picolisp { };
