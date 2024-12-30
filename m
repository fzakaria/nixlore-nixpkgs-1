From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pybugz: migrate from python312Packages.bugz
Date: Mon, 30 Dec 2024 16:15:56 +0000
Message-ID: <369439.patch.e67cc49668c7@nixpkgs.nixlore.dev>
In-Reply-To: <369439@nixpkgs.nixlore.dev>
References: <369439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369439/commits/e67cc49668c782ea2e0e250ea832237b1a4aa725
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pybugz/package.nix            | 27 +++++++++++++++++++
 .../python-modules/bugz/default.nix           | 27 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 4 files changed, 28 insertions(+), 29 deletions(-)
 create mode 100644 pkgs/by-name/py/pybugz/package.nix
 delete mode 100644 pkgs/development/python-modules/bugz/default.nix

diff --git a/pkgs/by-name/py/pybugz/package.nix b/pkgs/by-name/py/pybugz/package.nix
new file mode 100644
index 000000000000..20b23147e2dc
--- /dev/null
+++ b/pkgs/by-name/py/pybugz/package.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "bugz-0.9.3";
+  version = "0.13";
+
+  src = fetchFromGitHub {
+    owner = "williamh";
+    repo = "pybugz";
+    rev = "0.13";
+    sha256 = "1nw07q7r078dp82rcrhvvnhmnaqjx6f8a6cdjgrsiy6fryrx9dwz";
+  };
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/williamh/pybugz";
+    description = "Command line interface for Bugzilla";
+    mainProgram = "bugz";
+    license = licenses.gpl2;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/bugz/default.nix b/pkgs/development/python-modules/bugz/default.nix
deleted file mode 100644
index c44c9c5fdc73..000000000000
--- a/pkgs/development/python-modules/bugz/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-}:
-
-buildPythonPackage {
-  pname = "bugz-0.9.3";
-  version = "0.13";
-
-  src = fetchFromGitHub {
-    owner = "williamh";
-    repo = "pybugz";
-    rev = "0.13";
-    sha256 = "1nw07q7r078dp82rcrhvvnhmnaqjx6f8a6cdjgrsiy6fryrx9dwz";
-  };
-
-  doCheck = false;
-
-  meta = with lib; {
-    homepage = "https://github.com/williamh/pybugz";
-    description = "Command line interface for Bugzilla";
-    mainProgram = "bugz";
-    license = licenses.gpl2;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 83264b2be12a..bf272fbb5ec5 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -90,6 +90,7 @@ mapAliases ({
   boto = throw "boto was removed as it is deprecated upstream, had not been updated since 2018, and failed to build; please use boto3 and botocore"; # Added 2024-09-22
   bsblan = python-bsblan; # added 2022-11-04
   btchip = btchip-python; # added 2023-03-03
+  bugz = throw "use pkgs.pybugz instead"; # added 2024-12-31
   bugzilla = python-bugzilla; # added 2024-10-17
   buildbot = throw "use pkgs.buildbot instead"; # added 2022-04-07
   buildbot-ui = throw "use pkgs.buildbot-ui instead"; # added 2022-04-07
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 67e850576181..3de77224827f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1952,8 +1952,6 @@ self: super: with self; {
 
   bugwarrior = callPackage ../development/python-modules/bugwarrior { };
 
-  bugz = callPackage ../development/python-modules/bugz { };
-
   buienradar = callPackage ../development/python-modules/buienradar { };
 
   build = callPackage ../development/python-modules/build { };
