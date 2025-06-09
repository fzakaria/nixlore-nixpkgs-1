From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-machete: move to pkgs/by-name
Date: Mon, 09 Jun 2025 09:16:15 +0000
Message-ID: <415240.patch.853e5dd9210b@nixpkgs.nixlore.dev>
In-Reply-To: <415240@nixpkgs.nixlore.dev>
References: <415240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415240/commits/853e5dd9210bbb352b96065fafdfca16c5a1f621
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../git-machete/default.nix                   | 59 ------------------
 pkgs/by-name/gi/git-machete/package.nix       | 60 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 61 deletions(-)
 delete mode 100644 pkgs/applications/version-management/git-machete/default.nix
 create mode 100644 pkgs/by-name/gi/git-machete/package.nix

diff --git a/pkgs/applications/version-management/git-machete/default.nix b/pkgs/applications/version-management/git-machete/default.nix
deleted file mode 100644
index 5b9db51a215f..000000000000
--- a/pkgs/applications/version-management/git-machete/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  pytest-mock,
-  pytestCheckHook,
-  fetchFromGitHub,
-  installShellFiles,
-  git,
-  nix-update-script,
-}:
-
-buildPythonApplication rec {
-  pname = "git-machete";
-  version = "3.34.1";
-
-  src = fetchFromGitHub {
-    owner = "virtuslab";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-CllaviW7pqLD9XD4oSHyW2nG4lObkPWFseXZbtkNUQI=";
-  };
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  nativeCheckInputs = [
-    git
-    pytest-mock
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # Requires fully functioning shells including zsh modules and bash
-    # completion.
-    "completion_e2e"
-  ];
-
-  postInstall = ''
-    installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
-    installShellCompletion --zsh --name _git-machete completion/git-machete.completion.zsh
-    installShellCompletion --fish completion/git-machete.fish
-  '';
-
-  postInstallCheck = ''
-    test "$($out/bin/git-machete version)" = "git-machete version ${version}"
-  '';
-
-  passthru = {
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    homepage = "https://github.com/VirtusLab/git-machete";
-    description = "Git repository organizer and rebase/merge workflow automation tool";
-    changelog = "https://github.com/VirtusLab/git-machete/releases/tag/v${version}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ blitz ];
-    mainProgram = "git-machete";
-  };
-}
diff --git a/pkgs/by-name/gi/git-machete/package.nix b/pkgs/by-name/gi/git-machete/package.nix
new file mode 100644
index 000000000000..6dc30fe03830
--- /dev/null
+++ b/pkgs/by-name/gi/git-machete/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  installShellFiles,
+  git,
+  nix-update-script,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "git-machete";
+  version = "3.34.1";
+
+  src = fetchFromGitHub {
+    owner = "virtuslab";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-CllaviW7pqLD9XD4oSHyW2nG4lObkPWFseXZbtkNUQI=";
+  };
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  nativeCheckInputs =
+    [
+      git
+    ]
+    ++ (with python3.pkgs; [
+      pytest-mock
+      pytestCheckHook
+    ]);
+
+  disabledTests = [
+    # Requires fully functioning shells including zsh modules and bash
+    # completion.
+    "completion_e2e"
+  ];
+
+  postInstall = ''
+    installShellCompletion --bash --name git-machete completion/git-machete.completion.bash
+    installShellCompletion --zsh --name _git-machete completion/git-machete.completion.zsh
+    installShellCompletion --fish completion/git-machete.fish
+  '';
+
+  postInstallCheck = ''
+    test "$($out/bin/git-machete version)" = "git-machete version ${version}"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    homepage = "https://github.com/VirtusLab/git-machete";
+    description = "Git repository organizer and rebase/merge workflow automation tool";
+    changelog = "https://github.com/VirtusLab/git-machete/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ blitz ];
+    mainProgram = "git-machete";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9465ef1cb5d8..31f5b7fe7c9e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1307,8 +1307,6 @@ with pkgs;
 
   git-imerge = python3Packages.callPackage ../applications/version-management/git-imerge { };
 
-  git-machete = python3Packages.callPackage ../applications/version-management/git-machete { };
-
   git-publish = python3Packages.callPackage ../applications/version-management/git-publish { };
 
   git-recent = callPackage ../applications/version-management/git-recent {
