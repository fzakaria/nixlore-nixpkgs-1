From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] waagent: move to by-name
Date: Fri, 06 Sep 2024 13:56:18 +0000
Message-ID: <340098.patch.d300e2a889f1@nixpkgs.nixlore.dev>
In-Reply-To: <340098@nixpkgs.nixlore.dev>
References: <340098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340098/commits/d300e2a889f16212635161600a013f5ba83dd59c
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 .../networking/cluster/waagent/default.nix    | 77 -------------------
 .../cluster/waagent/dont-configure-sshd.patch | 23 ------
 .../wa/waagent/dont-configure-sshd.patch      | 23 ++++++
 pkgs/by-name/wa/waagent/package.nix           | 77 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 100 insertions(+), 102 deletions(-)
 delete mode 100644 pkgs/applications/networking/cluster/waagent/default.nix
 delete mode 100644 pkgs/applications/networking/cluster/waagent/dont-configure-sshd.patch
 create mode 100644 pkgs/by-name/wa/waagent/dont-configure-sshd.patch
 create mode 100644 pkgs/by-name/wa/waagent/package.nix

diff --git a/pkgs/applications/networking/cluster/waagent/default.nix b/pkgs/applications/networking/cluster/waagent/default.nix
deleted file mode 100644
index d8966da7bddf..000000000000
--- a/pkgs/applications/networking/cluster/waagent/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  coreutils,
-  fetchFromGitHub,
-  lib,
-  python39,
-  bash,
-}:
-
-let
-  # the latest python version that waagent test against according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/.github/workflows/ci_pr.yml#L75
-  python = python39;
-
-in
-python.pkgs.buildPythonApplication rec {
-  pname = "waagent";
-  version = "2.11.1.4";
-  src = fetchFromGitHub {
-    owner = "Azure";
-    repo = "WALinuxAgent";
-    rev = "refs/tags/v${version}";
-    sha256 = "sha256-5V9js9gGkIsdGYrQQK/V6tPfL9lh2Cht4llOKBVTyOM=";
-  };
-  patches = [
-    # Suppress the following error when waagent tries to configure sshd:
-    # Read-only file system: '/etc/ssh/sshd_config'
-    ./dont-configure-sshd.patch
-  ];
-  doCheck = false;
-
-  # Replace tools used in udev rules with their full path and ensure they are present.
-  postPatch = ''
-    substituteInPlace config/66-azure-storage.rules \
-      --replace-fail readlink ${coreutils}/bin/readlink \
-      --replace-fail cut ${coreutils}/bin/cut \
-      --replace-fail /bin/sh ${bash}/bin/sh
-    substituteInPlace config/99-azure-product-uuid.rules \
-      --replace-fail "/bin/chmod" "${coreutils}/bin/chmod"
-  '';
-
-  propagatedBuildInputs = [ python.pkgs.distro ];
-
-  # The udev rules are placed to the wrong place.
-  # Move them to their default location.
-  # Keep $out/${python.sitePackages}/usr/sbin/waagent where it is.
-  # waagent re-executes itself in UpdateHandler.run_latest, even if autoupdate
-  # is disabled, manually spawning a python interprever with argv0.
-  # We can't use the default python program wrapping mechanism, as it uses
-  # wrapProgram which doesn't support --argv0.
-  # So instead we make our own wrapper in $out/bin/waagent, setting PATH and
-  # PYTHONPATH.
-  # PATH contains our PYTHON, and PYTHONPATH stays set, so this should somewhat
-  # still work.
-  preFixup = ''
-    mv $out/${python.sitePackages}/etc $out/
-
-    buildPythonPath
-
-    mkdir -p $out/bin
-    makeWrapper $out/${python.sitePackages}/usr/sbin/waagent $out/bin/waagent \
-      --set PYTHONPATH $PYTHONPATH \
-      --prefix PATH : $program_PATH \
-      --argv0 $out/${python.sitePackages}/usr/sbin/waagent
-  '';
-
-  dontWrapPythonPrograms = false;
-
-  meta = {
-    description = "Microsoft Azure Linux Agent (waagent)";
-    mainProgram = "waagent";
-    longDescription = ''
-      The Microsoft Azure Linux Agent (waagent)
-      manages Linux provisioning and VM interaction with the Azure
-      Fabric Controller'';
-    homepage = "https://github.com/Azure/WALinuxAgent";
-    license = with lib.licenses; [ asl20 ];
-  };
-}
diff --git a/pkgs/applications/networking/cluster/waagent/dont-configure-sshd.patch b/pkgs/applications/networking/cluster/waagent/dont-configure-sshd.patch
deleted file mode 100644
index 9068f4a3ddd3..000000000000
--- a/pkgs/applications/networking/cluster/waagent/dont-configure-sshd.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-From 383e7c826906baedcd12ae7c20a4a5d4b32b104a Mon Sep 17 00:00:00 2001
-From: "Yang, Bo" <bo@preemo.io>
-Date: Wed, 8 Nov 2023 23:08:07 +0000
-Subject: [PATCH] Don't configure sshd
-
----
- azurelinuxagent/pa/provision/default.py | 3 ---
- 1 file changed, 3 deletions(-)
-
-diff --git a/azurelinuxagent/pa/provision/default.py b/azurelinuxagent/pa/provision/default.py
-index 91fe04edab..48edf01490 100644
---- a/azurelinuxagent/pa/provision/default.py
-+++ b/azurelinuxagent/pa/provision/default.py
-@@ -237,9 +237,6 @@ def config_user_account(self, ovfenv):
-         self.osutil.conf_sudoer(ovfenv.username,
-                                 nopasswd=ovfenv.user_password is None)
- 
--        logger.info("Configure sshd")
--        self.osutil.conf_sshd(ovfenv.disable_ssh_password_auth)
--
-         self.deploy_ssh_pubkeys(ovfenv)
-         self.deploy_ssh_keypairs(ovfenv)
- 
diff --git a/pkgs/by-name/wa/waagent/dont-configure-sshd.patch b/pkgs/by-name/wa/waagent/dont-configure-sshd.patch
new file mode 100644
index 000000000000..9068f4a3ddd3
--- /dev/null
+++ b/pkgs/by-name/wa/waagent/dont-configure-sshd.patch
@@ -0,0 +1,23 @@
+From 383e7c826906baedcd12ae7c20a4a5d4b32b104a Mon Sep 17 00:00:00 2001
+From: "Yang, Bo" <bo@preemo.io>
+Date: Wed, 8 Nov 2023 23:08:07 +0000
+Subject: [PATCH] Don't configure sshd
+
+---
+ azurelinuxagent/pa/provision/default.py | 3 ---
+ 1 file changed, 3 deletions(-)
+
+diff --git a/azurelinuxagent/pa/provision/default.py b/azurelinuxagent/pa/provision/default.py
+index 91fe04edab..48edf01490 100644
+--- a/azurelinuxagent/pa/provision/default.py
++++ b/azurelinuxagent/pa/provision/default.py
+@@ -237,9 +237,6 @@ def config_user_account(self, ovfenv):
+         self.osutil.conf_sudoer(ovfenv.username,
+                                 nopasswd=ovfenv.user_password is None)
+ 
+-        logger.info("Configure sshd")
+-        self.osutil.conf_sshd(ovfenv.disable_ssh_password_auth)
+-
+         self.deploy_ssh_pubkeys(ovfenv)
+         self.deploy_ssh_keypairs(ovfenv)
+ 
diff --git a/pkgs/by-name/wa/waagent/package.nix b/pkgs/by-name/wa/waagent/package.nix
new file mode 100644
index 000000000000..d8966da7bddf
--- /dev/null
+++ b/pkgs/by-name/wa/waagent/package.nix
@@ -0,0 +1,77 @@
+{
+  coreutils,
+  fetchFromGitHub,
+  lib,
+  python39,
+  bash,
+}:
+
+let
+  # the latest python version that waagent test against according to https://github.com/Azure/WALinuxAgent/blob/28345a55f9b21dae89472111635fd6e41809d958/.github/workflows/ci_pr.yml#L75
+  python = python39;
+
+in
+python.pkgs.buildPythonApplication rec {
+  pname = "waagent";
+  version = "2.11.1.4";
+  src = fetchFromGitHub {
+    owner = "Azure";
+    repo = "WALinuxAgent";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-5V9js9gGkIsdGYrQQK/V6tPfL9lh2Cht4llOKBVTyOM=";
+  };
+  patches = [
+    # Suppress the following error when waagent tries to configure sshd:
+    # Read-only file system: '/etc/ssh/sshd_config'
+    ./dont-configure-sshd.patch
+  ];
+  doCheck = false;
+
+  # Replace tools used in udev rules with their full path and ensure they are present.
+  postPatch = ''
+    substituteInPlace config/66-azure-storage.rules \
+      --replace-fail readlink ${coreutils}/bin/readlink \
+      --replace-fail cut ${coreutils}/bin/cut \
+      --replace-fail /bin/sh ${bash}/bin/sh
+    substituteInPlace config/99-azure-product-uuid.rules \
+      --replace-fail "/bin/chmod" "${coreutils}/bin/chmod"
+  '';
+
+  propagatedBuildInputs = [ python.pkgs.distro ];
+
+  # The udev rules are placed to the wrong place.
+  # Move them to their default location.
+  # Keep $out/${python.sitePackages}/usr/sbin/waagent where it is.
+  # waagent re-executes itself in UpdateHandler.run_latest, even if autoupdate
+  # is disabled, manually spawning a python interprever with argv0.
+  # We can't use the default python program wrapping mechanism, as it uses
+  # wrapProgram which doesn't support --argv0.
+  # So instead we make our own wrapper in $out/bin/waagent, setting PATH and
+  # PYTHONPATH.
+  # PATH contains our PYTHON, and PYTHONPATH stays set, so this should somewhat
+  # still work.
+  preFixup = ''
+    mv $out/${python.sitePackages}/etc $out/
+
+    buildPythonPath
+
+    mkdir -p $out/bin
+    makeWrapper $out/${python.sitePackages}/usr/sbin/waagent $out/bin/waagent \
+      --set PYTHONPATH $PYTHONPATH \
+      --prefix PATH : $program_PATH \
+      --argv0 $out/${python.sitePackages}/usr/sbin/waagent
+  '';
+
+  dontWrapPythonPrograms = false;
+
+  meta = {
+    description = "Microsoft Azure Linux Agent (waagent)";
+    mainProgram = "waagent";
+    longDescription = ''
+      The Microsoft Azure Linux Agent (waagent)
+      manages Linux provisioning and VM interaction with the Azure
+      Fabric Controller'';
+    homepage = "https://github.com/Azure/WALinuxAgent";
+    license = with lib.licenses; [ asl20 ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e69ca4d78f5b..4afbc9a5de7c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17025,8 +17025,6 @@ with pkgs;
 
   eltclsh = callPackage ../development/tools/eltclsh { };
 
-  waagent = callPackage ../applications/networking/cluster/waagent { };
-
   wasm = ocamlPackages.wasm;
 
   wasm3 = callPackage ../development/interpreters/wasm3 { };
