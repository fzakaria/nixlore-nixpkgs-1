From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.command-runner: rename from command_runner
Date: Wed, 06 Mar 2024 18:29:29 +0000
Message-ID: <293827.patch.9f13d7399c5b@nixpkgs.nixlore.dev>
In-Reply-To: <293827@nixpkgs.nixlore.dev>
References: <293827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293827/commits/9f13d7399c5b42c89cf610a1dc0b7a4de8bd65ee
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/command-runner/default.nix | 25 +++++++++++++++++++
 .../python-modules/command_runner/default.nix | 24 ------------------
 pkgs/servers/monitoring/librenms/default.nix  |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 28 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/command-runner/default.nix
 delete mode 100644 pkgs/development/python-modules/command_runner/default.nix

diff --git a/pkgs/development/python-modules/command-runner/default.nix b/pkgs/development/python-modules/command-runner/default.nix
new file mode 100644
index 000000000000..fb8fd94f8030
--- /dev/null
+++ b/pkgs/development/python-modules/command-runner/default.nix
@@ -0,0 +1,25 @@
+{ lib, buildPythonPackage, fetchPypi, psutil }:
+
+buildPythonPackage rec {
+  pname = "command-runner";
+  version = "1.6.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    pname = "command_runner";
+    inherit version;
+    sha256 = "sha256-lzt1UhhrPqQrBKsRmPhqhtOIfFlCteQqo6sZ6rOut0A=";
+  };
+
+  propagatedBuildInputs = [ psutil ];
+
+  meta = with lib; {
+    homepage = "https://github.com/netinvent/command_runner";
+    description = ''
+      Platform agnostic command execution, timed background jobs with live
+      stdout/stderr output capture, and UAC/sudo elevation
+    '';
+    license = licenses.bsd3;
+    maintainers = teams.wdz.members;
+  };
+}
diff --git a/pkgs/development/python-modules/command_runner/default.nix b/pkgs/development/python-modules/command_runner/default.nix
deleted file mode 100644
index 67fef574f094..000000000000
--- a/pkgs/development/python-modules/command_runner/default.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, buildPythonPackage, fetchPypi, psutil }:
-
-buildPythonPackage rec {
-  pname = "command_runner";
-  version = "1.6.0";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "sha256-lzt1UhhrPqQrBKsRmPhqhtOIfFlCteQqo6sZ6rOut0A=";
-  };
-
-  propagatedBuildInputs = [ psutil ];
-
-  meta = with lib; {
-    homepage = "https://github.com/netinvent/command_runner";
-    description = ''
-      Platform agnostic command execution, timed background jobs with live
-      stdout/stderr output capture, and UAC/sudo elevation
-    '';
-    license = licenses.bsd3;
-    maintainers = teams.wdz.members;
-  };
-}
diff --git a/pkgs/servers/monitoring/librenms/default.nix b/pkgs/servers/monitoring/librenms/default.nix
index 0fab1b334890..58b4e5619564 100644
--- a/pkgs/servers/monitoring/librenms/default.nix
+++ b/pkgs/servers/monitoring/librenms/default.nix
@@ -45,7 +45,7 @@ in phpPackage.buildComposerProject rec {
       redis
       setuptools
       psutil
-      command_runner
+      command-runner
     ]))
   ];
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a79f097d53a4..7cdafb165bc9 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -85,6 +85,7 @@ mapAliases ({
   cntk = throw "cntk has been removed from nixpkgs, as it was broken and unmaintained"; # Added 2023-10-09
   codespell = throw "codespell has been promoted to a top-level attribute"; # Added 2022-10-02
   ColanderAlchemy = colanderalchemy; # added 2023-02-19
+  command_runner = command-runner; # added 2024-03-06
   CommonMark = commonmark; # added 2023-02-1
   ConfigArgParse = configargparse; # added 2021-03-18
   coronavirus = throw "coronavirus was removed, because the source is not providing the data anymore."; # added 2023-05-04
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86faee8e0e70..9fa36abff90d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1933,7 +1933,7 @@ self: super: with self; {
 
   comicon = callPackage ../development/python-modules/comicon { };
 
-  command_runner = callPackage ../development/python-modules/command_runner { };
+  command-runner = callPackage ../development/python-modules/command-runner { };
 
   connect-box = callPackage ../development/python-modules/connect_box { };
 
