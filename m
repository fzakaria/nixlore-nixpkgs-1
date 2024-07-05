From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] awscli: 1.33.11 -> 1.33.21
Date: Fri, 05 Jul 2024 11:15:02 +0000
Message-ID: <324788.patch.6154ed13cfb0@nixpkgs.nixlore.dev>
In-Reply-To: <324788@nixpkgs.nixlore.dev>
References: <324788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324788/commits/6154ed13cfb0fa2868735e4b6b58f44d5b4386eb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awscli/package.nix  | 89 ++++++++++++++++++++++++++++
 pkgs/tools/admin/awscli/default.nix | 90 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 -
 3 files changed, 89 insertions(+), 92 deletions(-)
 create mode 100644 pkgs/by-name/aw/awscli/package.nix
 delete mode 100644 pkgs/tools/admin/awscli/default.nix

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
new file mode 100644
index 000000000000..d5a3212112cd
--- /dev/null
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -0,0 +1,89 @@
+{ lib
+, python3
+, fetchPypi
+, groff
+, less
+, nix-update-script
+, testers
+, awscli
+}:
+
+let
+  self = python3.pkgs.buildPythonApplication rec {
+    pname = "awscli";
+    # N.B: if you change this, change botocore and boto3 to a matching version too
+    # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
+    version = "1.33.21";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit pname version;
+      hash = "sha256-0KcgnjI8hbKNhc/6lHD/9mTV+GG7O1vahDMp4INvV2A=";
+    };
+
+    pythonRelaxDeps = [
+      # botocore must not be relaxed
+      "docutils"
+      "rsa"
+    ];
+
+    build-system = [
+      python3.pkgs.setuptools
+    ];
+
+    dependencies = with python3.pkgs; [
+      botocore
+      s3transfer
+      colorama
+      docutils
+      rsa
+      pyyaml
+      groff
+      less
+    ];
+
+    postInstall = ''
+      mkdir -p $out/share/bash-completion/completions
+      echo "complete -C $out/bin/aws_completer aws" > $out/share/bash-completion/completions/awscli
+
+      mkdir -p $out/share/zsh/site-functions
+      mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
+
+      rm $out/bin/aws.cmd
+    '';
+
+    doInstallCheck = true;
+
+    installCheckPhase = ''
+      runHook preInstallCheck
+
+      $out/bin/aws --version | grep "${python3.pkgs.botocore.version}"
+      $out/bin/aws --version | grep "${version}"
+
+      runHook postInstallCheck
+    '';
+
+    passthru = {
+      python = python3; # for aws_shell
+      updateScript = nix-update-script {
+        extraArgs = [ "--version=skip" ];
+      };
+      tests.version = testers.testVersion {
+        package = awscli;
+        command = "aws --version";
+        inherit version;
+      };
+    };
+
+    meta = {
+      homepage = "https://aws.amazon.com/cli/";
+      changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
+      description = "Unified tool to manage your AWS services";
+      license = lib.licenses.asl20;
+      mainProgram = "aws";
+      maintainers = [ lib.maintainers.anthonyroussel ];
+    };
+  };
+in
+assert self ? pythonRelaxDeps -> !(lib.elem "botocore" self.pythonRelaxDeps);
+self
diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
deleted file mode 100644
index f3e5fc97e323..000000000000
--- a/pkgs/tools/admin/awscli/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ lib
-, python3
-, fetchPypi
-, groff
-, less
-, nix-update-script
-, testers
-, awscli
-}:
-
-let
-  self = python3.pkgs.buildPythonApplication rec {
-    pname = "awscli";
-    # N.B: if you change this, change botocore and boto3 to a matching version too
-    # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.33.11";
-    pyproject = true;
-
-    src = fetchPypi {
-      inherit pname version;
-      hash = "sha256-Q8qtGChOnscOm7m3s7bWwUFmrUwMua9N6uz1Lyc8QIY=";
-    };
-
-    pythonRelaxDeps = [
-      # botocore must not be relaxed
-      "colorama"
-      "docutils"
-      "rsa"
-    ];
-
-    build-system = [
-      python3.pkgs.setuptools
-    ];
-
-    propagatedBuildInputs = with python3.pkgs; [
-      botocore
-      s3transfer
-      colorama
-      docutils
-      rsa
-      pyyaml
-      groff
-      less
-    ];
-
-    postInstall = ''
-      mkdir -p $out/share/bash-completion/completions
-      echo "complete -C $out/bin/aws_completer aws" > $out/share/bash-completion/completions/awscli
-
-      mkdir -p $out/share/zsh/site-functions
-      mv $out/bin/aws_zsh_completer.sh $out/share/zsh/site-functions
-
-      rm $out/bin/aws.cmd
-    '';
-
-    doInstallCheck = true;
-
-    installCheckPhase = ''
-      runHook preInstallCheck
-
-      $out/bin/aws --version | grep "${python3.pkgs.botocore.version}"
-      $out/bin/aws --version | grep "${version}"
-
-      runHook postInstallCheck
-    '';
-
-    passthru = {
-      python = python3; # for aws_shell
-      updateScript = nix-update-script {
-        extraArgs = [ "--version=skip" ];
-      };
-      tests.version = testers.testVersion {
-        package = awscli;
-        command = "aws --version";
-        inherit version;
-      };
-    };
-
-    meta = with lib; {
-      homepage = "https://aws.amazon.com/cli/";
-      changelog = "https://github.com/aws/aws-cli/blob/${version}/CHANGELOG.rst";
-      description = "Unified tool to manage your AWS services";
-      license = licenses.asl20;
-      mainProgram = "aws";
-      maintainers = with maintainers; [ anthonyroussel ];
-    };
-  };
-in
-assert self ? pythonRelaxDeps -> !(lib.elem "botocore" self.pythonRelaxDeps);
-self
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d48e0156367b..96fb940302b5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3271,8 +3271,6 @@ with pkgs;
 
   aws-iam-authenticator = callPackage ../tools/security/aws-iam-authenticator { };
 
-  awscli = callPackage ../tools/admin/awscli { };
-
   awscli2 = callPackage ../by-name/aw/awscli2/package.nix {
     # change when https://github.com/aws/aws-cli/issues/8342 resolved
     python3 = python311;
