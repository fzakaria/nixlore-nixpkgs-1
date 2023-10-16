From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.guzzle-sphinx-theme: rename from guzzle_sphinx_theme
Date: Mon, 16 Oct 2023 06:06:21 +0000
Message-ID: <261330.patch.ef9376fccedb@nixpkgs.nixlore.dev>
In-Reply-To: <261330@nixpkgs.nixlore.dev>
References: <261330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261330/commits/ef9376fccedbe89723cd2d32e1dad0ba3fb387dd
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../guzzle-sphinx-theme/default.nix           | 23 +++++++++++++++++++
 .../guzzle_sphinx_theme/default.nix           | 22 ------------------
 pkgs/tools/backup/borgbackup/default.nix      |  2 +-
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 26 insertions(+), 24 deletions(-)
 create mode 100644 pkgs/development/python-modules/guzzle-sphinx-theme/default.nix
 delete mode 100644 pkgs/development/python-modules/guzzle_sphinx_theme/default.nix

diff --git a/pkgs/development/python-modules/guzzle-sphinx-theme/default.nix b/pkgs/development/python-modules/guzzle-sphinx-theme/default.nix
new file mode 100644
index 000000000000..fae7aefac3f7
--- /dev/null
+++ b/pkgs/development/python-modules/guzzle-sphinx-theme/default.nix
@@ -0,0 +1,23 @@
+{ lib, buildPythonPackage, sphinx, fetchPypi }:
+
+buildPythonPackage rec {
+  pname = "guzzle-sphinx-theme";
+  version = "0.7.11";
+  src = fetchPypi {
+    pname = "guzzle_sphinx_theme";
+    inherit version;
+    sha256 = "1rnkzrrsbnifn3vsb4pfaia3nlvgvw6ndpxp7lzjrh23qcwid34v";
+  };
+
+  doCheck = false; # no tests
+
+  propagatedBuildInputs = [ sphinx ];
+
+  meta = with lib; {
+    description = "Sphinx theme used by Guzzle: http://guzzlephp.org";
+    homepage = "https://github.com/guzzle/guzzle_sphinx_theme/";
+    license = licenses.mit;
+    maintainers = with maintainers; [ flokli ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix b/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
deleted file mode 100644
index 6f765bd98d6b..000000000000
--- a/pkgs/development/python-modules/guzzle_sphinx_theme/default.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{ lib, buildPythonPackage, sphinx, fetchPypi }:
-
-buildPythonPackage rec {
-  pname = "guzzle_sphinx_theme";
-  version = "0.7.11";
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1rnkzrrsbnifn3vsb4pfaia3nlvgvw6ndpxp7lzjrh23qcwid34v";
-  };
-
-  doCheck = false; # no tests
-
-  propagatedBuildInputs = [ sphinx ];
-
-  meta = with lib; {
-    description = "Sphinx theme used by Guzzle: http://guzzlephp.org";
-    homepage = "https://github.com/guzzle/guzzle_sphinx_theme/";
-    license = licenses.mit;
-    maintainers = with maintainers; [ flokli ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/backup/borgbackup/default.nix b/pkgs/tools/backup/borgbackup/default.nix
index a900df590eac..e11f3f1ad498 100644
--- a/pkgs/tools/backup/borgbackup/default.nix
+++ b/pkgs/tools/backup/borgbackup/default.nix
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication rec {
 
     # docs
     sphinxHook
-    guzzle_sphinx_theme
+    guzzle-sphinx-theme
 
     # shell completions
     installShellFiles
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 94eeeb99eb80..a1ed89ad62ed 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -173,6 +173,7 @@ mapAliases ({
   graphite_beacon = throw "graphite_beacon was removed, because it is no longer maintained"; # added 2022-07-09
   grappelli_safe = grappelli-safe; # added 2023-10-08
   grpc_google_iam_v1 = grpc-google-iam-v1; # added 2021-08-21
+  guzzle_sphinx_theme = guzzle-sphinx-theme; # added 2023-10-16
   ha-av = throw "ha-av was removed, because it is no longer maintained"; # added 2022-04-06
   HAP-python = hap-python; # added 2021-06-01
   hangups = throw "hangups was removed because Google Hangouts has been shut down"; # added 2023-02-13
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a335505450ef..3e12af205cfb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4805,7 +4805,7 @@ self: super: with self; {
   else
     throw "gurobipy not yet supported on ${stdenv.hostPlatform.system}";
 
-  guzzle_sphinx_theme = callPackage ../development/python-modules/guzzle_sphinx_theme { };
+  guzzle-sphinx-theme = callPackage ../development/python-modules/guzzle-sphinx-theme { };
 
   gvm-tools = callPackage ../development/python-modules/gvm-tools { };
 
