From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] toot: move to pkgs/by-name
Date: Wed, 30 Oct 2024 12:07:16 +0000
Message-ID: <352361.patch.3283d8742cf0@nixpkgs.nixlore.dev>
In-Reply-To: <352361@nixpkgs.nixlore.dev>
References: <352361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352361/commits/3283d8742cf029d38d67a18a7888d46c26adecad
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/toot/default.nix | 36 -------------------------
 pkgs/by-name/to/toot/package.nix        | 36 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/applications/misc/toot/default.nix
 create mode 100644 pkgs/by-name/to/toot/package.nix

diff --git a/pkgs/applications/misc/toot/default.nix b/pkgs/applications/misc/toot/default.nix
deleted file mode 100644
index 496644ff4d42..000000000000
--- a/pkgs/applications/misc/toot/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib, fetchFromGitHub, python3Packages, nixosTests }:
-
-python3Packages.buildPythonApplication rec {
-  pname = "toot";
-  version = "0.42.0";
-
-  src = fetchFromGitHub {
-    owner  = "ihabunek";
-    repo   = "toot";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-FxA/loJzb/DBI1vWC71IFqdFcwjwIezhBJCGNeBzRoU=";
-  };
-
-  nativeCheckInputs = with python3Packages; [ pytest ];
-
-  propagatedBuildInputs = with python3Packages;
-  [
-    requests beautifulsoup4 future wcwidth
-    urwid urwidgets psycopg2 tomlkit click
-  ];
-
-  checkPhase = ''
-    py.test
-  '';
-
-  passthru.tests.toot = nixosTests.pleroma;
-
-  meta = with lib; {
-    description = "Mastodon CLI interface";
-    mainProgram = "toot";
-    homepage    = "https://github.com/ihabunek/toot";
-    license     = licenses.gpl3;
-    maintainers = [ maintainers.matthiasbeyer ];
-  };
-
-}
diff --git a/pkgs/by-name/to/toot/package.nix b/pkgs/by-name/to/toot/package.nix
new file mode 100644
index 000000000000..496644ff4d42
--- /dev/null
+++ b/pkgs/by-name/to/toot/package.nix
@@ -0,0 +1,36 @@
+{ lib, fetchFromGitHub, python3Packages, nixosTests }:
+
+python3Packages.buildPythonApplication rec {
+  pname = "toot";
+  version = "0.42.0";
+
+  src = fetchFromGitHub {
+    owner  = "ihabunek";
+    repo   = "toot";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-FxA/loJzb/DBI1vWC71IFqdFcwjwIezhBJCGNeBzRoU=";
+  };
+
+  nativeCheckInputs = with python3Packages; [ pytest ];
+
+  propagatedBuildInputs = with python3Packages;
+  [
+    requests beautifulsoup4 future wcwidth
+    urwid urwidgets psycopg2 tomlkit click
+  ];
+
+  checkPhase = ''
+    py.test
+  '';
+
+  passthru.tests.toot = nixosTests.pleroma;
+
+  meta = with lib; {
+    description = "Mastodon CLI interface";
+    mainProgram = "toot";
+    homepage    = "https://github.com/ihabunek/toot";
+    license     = licenses.gpl3;
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cc4f4b0c2b32..e469584d9c88 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32769,8 +32769,6 @@ with pkgs;
 
   tony = libsForQt5.callPackage ../applications/audio/tony { };
 
-  toot = callPackage ../applications/misc/toot { };
-
   toipe = callPackage ../applications/misc/toipe { };
 
   toxiproxy = callPackage ../development/tools/toxiproxy { };
