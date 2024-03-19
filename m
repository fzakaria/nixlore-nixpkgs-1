From: =?utf-8?q?Jan_van_Br=C3=BCgge?= <supermanitu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audible-cli: 0.2.6 -> 0.3.1
Date: Tue, 19 Mar 2024 22:23:38 +0000
Message-ID: <297276.patch.2c6585657cf7@nixpkgs.nixlore.dev>
In-Reply-To: <297276@nixpkgs.nixlore.dev>
References: <297276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297276/commits/2c6585657cf7ab0c093582a6042702fa825d7a26
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also adds an update script for the future
---
 pkgs/by-name/au/audible-cli/package.nix | 65 +++++++++++++++++++++++++
 pkgs/tools/misc/audible-cli/default.nix | 64 ------------------------
 pkgs/top-level/all-packages.nix         |  2 -
 3 files changed, 65 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/au/audible-cli/package.nix
 delete mode 100644 pkgs/tools/misc/audible-cli/default.nix

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
new file mode 100644
index 000000000000..7e78e2a8d395
--- /dev/null
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -0,0 +1,65 @@
+{ lib, python3Packages, fetchFromGitHub, installShellFiles, nix-update-script }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "audible-cli";
+  version = "0.3.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mkb79";
+    repo = "audible-cli";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-AYL7lcYYY7gK12Id94aHRWRlCiznnF4r+lpI5VFpAWY=";
+  };
+
+  nativeBuildInputs = with python3Packages; [
+    pythonRelaxDepsHook
+    setuptools
+  ] ++ [
+    installShellFiles
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    aiofiles
+    audible
+    click
+    httpx
+    packaging
+    pillow
+    questionary
+    setuptools
+    tabulate
+    toml
+    tqdm
+  ];
+
+  pythonRelaxDeps = [
+    "httpx"
+  ];
+
+  postInstall = ''
+    export PATH=$out/bin:$PATH
+    installShellCompletion --cmd audible \
+      --bash <(source utils/code_completion/audible-complete-bash.sh) \
+      --fish <(source utils/code_completion/audible-complete-zsh-fish.sh) \
+      --zsh <(source utils/code_completion/audible-complete-zsh-fish.sh)
+  '';
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "audible_cli"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "A command line interface for audible package. With the cli you can download your Audible books, cover, chapter files";
+    license = licenses.agpl3Only;
+    homepage = "https://github.com/mkb79/audible-cli";
+    changelog = "https://github.com/mkb79/audible-cli/blob/${src.rev}/CHANGELOG.md";
+    maintainers = with maintainers; [ jvanbruegge ];
+    mainProgram = "audible";
+  };
+}
diff --git a/pkgs/tools/misc/audible-cli/default.nix b/pkgs/tools/misc/audible-cli/default.nix
deleted file mode 100644
index 4d0134e8eaee..000000000000
--- a/pkgs/tools/misc/audible-cli/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib, python3Packages, fetchFromGitHub, installShellFiles }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "audible-cli";
-  version = "0.2.6";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mkb79";
-    repo = "audible-cli";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-J81RcehFokOpsQBJLvmeihSrlMyX0geHPl3PPxvGjmY=";
-  };
-
-  nativeBuildInputs = with python3Packages; [
-    pythonRelaxDepsHook
-    setuptools
-  ] ++ [
-    installShellFiles
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    aiofiles
-    audible
-    click
-    httpx
-    packaging
-    pillow
-    questionary
-    setuptools
-    tabulate
-    toml
-    tqdm
-  ];
-
-  pythonRelaxDeps = [
-    "httpx"
-    "audible"
-  ];
-
-  postInstall = ''
-    export PATH=$out/bin:$PATH
-    installShellCompletion --cmd audible \
-      --bash <(source utils/code_completion/audible-complete-bash.sh) \
-      --fish <(source utils/code_completion/audible-complete-zsh-fish.sh) \
-      --zsh <(source utils/code_completion/audible-complete-zsh-fish.sh)
-  '';
-
-  # upstream has no tests
-  doCheck = false;
-
-  pythonImportsCheck = [
-    "audible_cli"
-  ];
-
-  meta = with lib; {
-    description = "A command line interface for audible package. With the cli you can download your Audible books, cover, chapter files";
-    license = licenses.agpl3Only;
-    homepage = "https://github.com/mkb79/audible-cli";
-    changelog = "https://github.com/mkb79/audible-cli/blob/${src.rev}/CHANGELOG.md";
-    maintainers = with maintainers; [ jvanbruegge ];
-    mainProgram = "audible";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fe33a9967639..9d7c7952e816 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1711,8 +1711,6 @@ with pkgs;
 
   arubaotp-seed-extractor = callPackage ../tools/security/arubaotp-seed-extractor { };
 
-  audible-cli = callPackage ../tools/misc/audible-cli { };
-
   auditwheel = with python3Packages; toPythonApplication auditwheel;
 
   amidst = callPackage ../tools/games/minecraft/amidst { };
