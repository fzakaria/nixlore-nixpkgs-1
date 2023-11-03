From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wtfis: migrate to by-name
Date: Fri, 03 Nov 2023 16:28:15 +0000
Message-ID: <265261.patch.9348cd9b37b8@nixpkgs.nixlore.dev>
In-Reply-To: <265261@nixpkgs.nixlore.dev>
References: <265261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265261/commits/9348cd9b37b81a2298891a1dbdafc5baa128132a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wt/wtfis/package.nix       | 47 +++++++++++++++++++++++++
 pkgs/tools/networking/wtfis/default.nix | 47 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 47 insertions(+), 49 deletions(-)
 create mode 100644 pkgs/by-name/wt/wtfis/package.nix
 delete mode 100644 pkgs/tools/networking/wtfis/default.nix

diff --git a/pkgs/by-name/wt/wtfis/package.nix b/pkgs/by-name/wt/wtfis/package.nix
new file mode 100644
index 000000000000..b8b90da5b9f1
--- /dev/null
+++ b/pkgs/by-name/wt/wtfis/package.nix
@@ -0,0 +1,47 @@
+{ lib
+, python3
+, fetchFromGitHub
+}:
+
+let
+  pname = "wtfis";
+  version = "0.6.1";
+  src = fetchFromGitHub {
+    owner = "pirxthepilot";
+    repo = "wtfis";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-bHgv5+HoM1hFhpkqml+HxqiMDvKbMqsTH+zYtDrV7Ko=";
+  };
+in python3.pkgs.buildPythonApplication {
+  inherit pname version src;
+
+  format = "pyproject";
+
+  nativeBuildInputs = [
+    python3.pkgs.pythonRelaxDepsHook
+  ];
+
+  propagatedBuildInputs = [
+    python3.pkgs.hatchling
+    python3.pkgs.pydantic
+    python3.pkgs.python-dotenv
+    python3.pkgs.rich
+    python3.pkgs.shodan
+  ];
+
+  pythonRelaxDeps = [
+    "pydantic"
+    "python-dotenv"
+    "requests"
+    "rich"
+    "shodan"
+    "types-requests"
+  ];
+
+  meta = {
+    homepage = "https://github.com/pirxthepilot/wtfis";
+    description = "Passive hostname, domain and IP lookup tool for non-robots";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.AndersonTorres ];
+  };
+}
diff --git a/pkgs/tools/networking/wtfis/default.nix b/pkgs/tools/networking/wtfis/default.nix
deleted file mode 100644
index b8b90da5b9f1..000000000000
--- a/pkgs/tools/networking/wtfis/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{ lib
-, python3
-, fetchFromGitHub
-}:
-
-let
-  pname = "wtfis";
-  version = "0.6.1";
-  src = fetchFromGitHub {
-    owner = "pirxthepilot";
-    repo = "wtfis";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-bHgv5+HoM1hFhpkqml+HxqiMDvKbMqsTH+zYtDrV7Ko=";
-  };
-in python3.pkgs.buildPythonApplication {
-  inherit pname version src;
-
-  format = "pyproject";
-
-  nativeBuildInputs = [
-    python3.pkgs.pythonRelaxDepsHook
-  ];
-
-  propagatedBuildInputs = [
-    python3.pkgs.hatchling
-    python3.pkgs.pydantic
-    python3.pkgs.python-dotenv
-    python3.pkgs.rich
-    python3.pkgs.shodan
-  ];
-
-  pythonRelaxDeps = [
-    "pydantic"
-    "python-dotenv"
-    "requests"
-    "rich"
-    "shodan"
-    "types-requests"
-  ];
-
-  meta = {
-    homepage = "https://github.com/pirxthepilot/wtfis";
-    description = "Passive hostname, domain and IP lookup tool for non-robots";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.AndersonTorres ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8667f8be2cc..f7c408c1eaf0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41729,8 +41729,6 @@ with pkgs;
 
   undaemonize = callPackage ../tools/system/undaemonize { };
 
-  wtfis = callPackage ../tools/networking/wtfis { };
-
   houdini = callPackage ../applications/misc/houdini { };
 
   openfst = callPackage ../development/libraries/openfst { };
