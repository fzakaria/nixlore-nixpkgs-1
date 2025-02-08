From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_sshuttle:_1.1.2_=E2=86=92_1.2.0?=
Date: Sat, 08 Feb 2025 20:50:15 +0000
Message-ID: <380452.patch.58af78e82c6b@nixpkgs.nixlore.dev>
In-Reply-To: <380452@nixpkgs.nixlore.dev>
References: <380452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380452/commits/58af78e82c6b28190918631937fc9e258bb66a1a
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshuttle/package.nix | 16 ++++++++--------
 pkgs/by-name/ss/sshuttle/sudo.patch  | 13 -------------
 2 files changed, 8 insertions(+), 21 deletions(-)
 delete mode 100644 pkgs/by-name/ss/sshuttle/sudo.patch

diff --git a/pkgs/by-name/ss/sshuttle/package.nix b/pkgs/by-name/ss/sshuttle/package.nix
index c51ea66a1779..ca1d12bacce6 100644
--- a/pkgs/by-name/ss/sshuttle/package.nix
+++ b/pkgs/by-name/ss/sshuttle/package.nix
@@ -15,21 +15,21 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "sshuttle";
-  version = "1.1.2";
+  version = "1.2.0";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sshuttle";
     repo = "sshuttle";
-    rev = "v${version}";
-    hash = "sha256-7jiDTjtL4FiQ4GimSPtUDKPUA29l22a7XILN/s4/DQY=";
+    tag = "v${version}";
+    hash = "sha256-xJxFtyLTqPozTaPZxAYZySKIo9c23dwEzn6GHpxW1OY=";
   };
 
-  patches = [ ./sudo.patch ];
+  build-system = [ python3Packages.poetry-core ];
 
   nativeBuildInputs = [
     installShellFiles
     makeWrapper
-    python3Packages.setuptools-scm
     sphinx
   ];
 
@@ -61,7 +61,7 @@ python3Packages.buildPythonApplication rec {
       }" \
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Transparent proxy server that works as a poor man's VPN";
     mainProgram = "sshuttle";
     longDescription = ''
@@ -71,8 +71,8 @@ python3Packages.buildPythonApplication rec {
     '';
     homepage = "https://github.com/sshuttle/sshuttle";
     changelog = "https://github.com/sshuttle/sshuttle/blob/v${version}/CHANGES.rst";
-    license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
       domenkozar
       carlosdagos
     ];
diff --git a/pkgs/by-name/ss/sshuttle/sudo.patch b/pkgs/by-name/ss/sshuttle/sudo.patch
deleted file mode 100644
index f8e08ef26843..000000000000
--- a/pkgs/by-name/ss/sshuttle/sudo.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git i/sshuttle/client.py w/sshuttle/client.py
-index 29c3dfa..da813ed 100644
---- i/sshuttle/client.py
-+++ w/sshuttle/client.py
-@@ -209,7 +209,7 @@ class FirewallClient:
-     def __init__(self, method_name, sudo_pythonpath):
-         self.auto_nets = []
- 
--        argvbase = ([sys.executable, sys.argv[0]] +
-+        argvbase = ([sys.argv[0]] +
-                     ['-v'] * (helpers.verbose or 0) +
-                     ['--method', method_name] +
-                     ['--firewall'])
