From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrazer-daemon: 3.9.0 -> 3.10.1
Date: Tue, 25 Feb 2025 11:54:19 +0000
Message-ID: <384992.patch.c430ec374963@nixpkgs.nixlore.dev>
In-Reply-To: <384992@nixpkgs.nixlore.dev>
References: <384992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384992/commits/c430ec374963763af7bd04433be22042ee032aae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/openrazer/common.nix            | 14 +++++++-------
 .../python-modules/openrazer/daemon.nix            |  5 ++++-
 .../development/python-modules/openrazer/pylib.nix |  2 +-
 3 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/openrazer/common.nix b/pkgs/development/python-modules/openrazer/common.nix
index a54f14c99602..4a09be82ecf9 100644
--- a/pkgs/development/python-modules/openrazer/common.nix
+++ b/pkgs/development/python-modules/openrazer/common.nix
@@ -1,19 +1,19 @@
 { lib, fetchFromGitHub }:
 rec {
-  version = "3.9.0";
+  version = "3.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openrazer";
     repo = "openrazer";
-    rev = "v${version}";
-    hash = "sha256-MLwhqLPWdjg1ZUZP5Sig37RgZEeHlU+DyELpyMif6iY=";
+    tag = "v${version}";
+    hash = "sha256-igrGx7Y6ENtZatJCTAW43/0q6ZjljJ9/kU3QFli4yIU=";
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://openrazer.github.io/";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ evanjs ] ++ teams.lumiguide.members;
-    platforms = platforms.linux;
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ evanjs ] ++ lib.teams.lumiguide.members;
+    platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/openrazer/daemon.nix b/pkgs/development/python-modules/openrazer/daemon.nix
index 0bcfd6b51654..a6a089bd2845 100644
--- a/pkgs/development/python-modules/openrazer/daemon.nix
+++ b/pkgs/development/python-modules/openrazer/daemon.nix
@@ -33,6 +33,9 @@ buildPythonPackage (
     postPatch = ''
       substituteInPlace openrazer_daemon/daemon.py \
         --replace-fail "plugdev" "openrazer"
+      patchShebangs run_openrazer_daemon.py
+      substituteInPlace run_openrazer_daemon.py \
+        --replace-fail "/usr/share" "$out/share"
     '';
 
     nativeBuildInputs = [
@@ -46,7 +49,7 @@ buildPythonPackage (
       gtk3
     ];
 
-    propagatedBuildInputs = [
+    dependencies = [
       daemonize
       dbus-python
       pygobject3
diff --git a/pkgs/development/python-modules/openrazer/pylib.nix b/pkgs/development/python-modules/openrazer/pylib.nix
index 577f8595aba6..9f711dafa64e 100644
--- a/pkgs/development/python-modules/openrazer/pylib.nix
+++ b/pkgs/development/python-modules/openrazer/pylib.nix
@@ -20,7 +20,7 @@ buildPythonPackage (
 
     nativeBuildInputs = [ setuptools ];
 
-    propagatedBuildInputs = [
+    dependencies = [
       dbus-python
       numpy
       openrazer-daemon
