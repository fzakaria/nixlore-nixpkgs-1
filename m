From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] jcli: migrate to by-name
Date: Fri, 02 Aug 2024 14:54:45 +0000
Message-ID: <331792.patch.7e6aa6441a99@nixpkgs.nixlore.dev>
In-Reply-To: <331792@nixpkgs.nixlore.dev>
References: <331792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331792/commits/7e6aa6441a99d0bfe4caa39c1c1da35137ba8114
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jc/jcli/package.nix             | 49 ++++++++++++++++++++
 pkgs/development/tools/misc/jcli/default.nix | 49 --------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 49 insertions(+), 51 deletions(-)
 create mode 100644 pkgs/by-name/jc/jcli/package.nix
 delete mode 100644 pkgs/development/tools/misc/jcli/default.nix

diff --git a/pkgs/by-name/jc/jcli/package.nix b/pkgs/by-name/jc/jcli/package.nix
new file mode 100644
index 000000000000..6fd632af1a6a
--- /dev/null
+++ b/pkgs/by-name/jc/jcli/package.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "jcli";
+  version = "0.0.42";
+
+  src = fetchFromGitHub {
+    owner = "jenkins-zh";
+    repo = "jenkins-cli";
+    rev = "v${version}";
+    hash = "sha256-t9NE911TjAvoCsmf9F989DNQ+s9GhgUF7cwuyHefWts=";
+  };
+
+  vendorHash = "sha256-bmPnxFvdKU5zuMsCDboSOxP5f7NnMRwS/gN0sW7eTRA=";
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/linuxsuren/cobra-extension/version.version=${version}"
+  ];
+
+  doCheck = false;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall =
+    ''
+      mv $out/bin/{jenkins-cli,jcli}
+    ''
+    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+      installShellCompletion --cmd jcli \
+        --bash <($out/bin/jcli completion --type bash) \
+        --zsh <($out/bin/jcli completion --type zsh)
+    '';
+
+  meta = {
+    description = "Jenkins CLI allows you to manage your Jenkins in an easy way";
+    mainProgram = "jcli";
+    homepage = "https://github.com/jenkins-zh/jenkins-cli";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sikmir ];
+  };
+}
diff --git a/pkgs/development/tools/misc/jcli/default.nix b/pkgs/development/tools/misc/jcli/default.nix
deleted file mode 100644
index 6fd632af1a6a..000000000000
--- a/pkgs/development/tools/misc/jcli/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "jcli";
-  version = "0.0.42";
-
-  src = fetchFromGitHub {
-    owner = "jenkins-zh";
-    repo = "jenkins-cli";
-    rev = "v${version}";
-    hash = "sha256-t9NE911TjAvoCsmf9F989DNQ+s9GhgUF7cwuyHefWts=";
-  };
-
-  vendorHash = "sha256-bmPnxFvdKU5zuMsCDboSOxP5f7NnMRwS/gN0sW7eTRA=";
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/linuxsuren/cobra-extension/version.version=${version}"
-  ];
-
-  doCheck = false;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  postInstall =
-    ''
-      mv $out/bin/{jenkins-cli,jcli}
-    ''
-    + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-      installShellCompletion --cmd jcli \
-        --bash <($out/bin/jcli completion --type bash) \
-        --zsh <($out/bin/jcli completion --type zsh)
-    '';
-
-  meta = {
-    description = "Jenkins CLI allows you to manage your Jenkins in an easy way";
-    mainProgram = "jcli";
-    homepage = "https://github.com/jenkins-zh/jenkins-cli";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sikmir ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee98649d944a..b0701bea062c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9146,8 +9146,6 @@ with pkgs;
 
   jc = with python3Packages; toPythonApplication jc;
 
-  jcli = callPackage ../development/tools/misc/jcli { };
-
   jd-cli = callPackage ../tools/security/jd-cli { };
 
   jd-diff-patch = callPackage ../development/tools/jd-diff-patch { };
