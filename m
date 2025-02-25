From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arcanechat-tui: init at 0.11.1
Date: Tue, 25 Feb 2025 22:40:51 +0000
Message-ID: <385112.patch.820c9cbeb562@nixpkgs.nixlore.dev>
In-Reply-To: <385112@nixpkgs.nixlore.dev>
References: <385112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385112/commits/820c9cbeb562b3926629f2587877cd9173dde8ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

deltachat-cursed was renamed to arcanechat-tui
---
 pkgs/by-name/ar/arcanechat-tui/package.nix   | 51 +++++++++++++++++++
 pkgs/by-name/de/deltachat-cursed/package.nix | 52 --------------------
 pkgs/top-level/aliases.nix                   |  1 +
 3 files changed, 52 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/ar/arcanechat-tui/package.nix
 delete mode 100644 pkgs/by-name/de/deltachat-cursed/package.nix

diff --git a/pkgs/by-name/ar/arcanechat-tui/package.nix b/pkgs/by-name/ar/arcanechat-tui/package.nix
new file mode 100644
index 000000000000..e803ee1c8c8a
--- /dev/null
+++ b/pkgs/by-name/ar/arcanechat-tui/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  testers,
+  arcanechat-tui,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "arcanechat-tui";
+  version = "0.11.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ArcaneChat";
+    repo = "arcanechat-tui";
+    tag = "v${version}";
+    hash = "sha256-ARk0WkpJ2VhIdOHQzYmmsuherABNgqwjwnPWk92y9yA=";
+  };
+
+  build-system = with python3.pythonOnBuildForHost.pkgs; [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = with python3.pkgs; [
+    appdirs
+    deltachat2
+    urwid
+    urwid-readline
+  ];
+
+  doCheck = false; # no tests implemented
+
+  passthru.tests = {
+    version = testers.testVersion rec {
+      package = arcanechat-tui;
+      command = ''
+        HOME="$TEMP" ${lib.getExe package} --version
+      '';
+    };
+  };
+
+  meta = {
+    description = "Lightweight Delta Chat client";
+    homepage = "https://github.com/ArcaneChat/arcanechat-tui";
+    license = lib.licenses.gpl3Plus;
+    mainProgram = "arcanechat-tui";
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/by-name/de/deltachat-cursed/package.nix b/pkgs/by-name/de/deltachat-cursed/package.nix
deleted file mode 100644
index 603b48eed334..000000000000
--- a/pkgs/by-name/de/deltachat-cursed/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  python3,
-  fetchFromGitHub,
-  testers,
-  deltachat-cursed,
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "deltachat-cursed";
-  version = "0.10.0";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "adbenitez";
-    repo = "deltachat-cursed";
-    rev = "v${version}";
-    hash = "sha256-KCPIZf/8Acp9syFN1IHbf8hQrjk0yzniff+dVSSM/Ro=";
-  };
-
-  build-system = with python3.pythonOnBuildForHost.pkgs; [
-    setuptools
-    setuptools-scm
-  ];
-
-  dependencies = with python3.pkgs; [
-    appdirs
-    deltachat2
-    urwid
-    urwid-readline
-  ];
-
-  doCheck = false; # no tests implemented
-
-  passthru.tests = {
-    version = testers.testVersion rec {
-      package = deltachat-cursed;
-      command = ''
-        HOME="$TEMP" ${lib.getExe package} --version
-      '';
-    };
-  };
-
-  meta = with lib; {
-    description = "Lightweight Delta Chat client";
-    homepage = "https://github.com/adbenitez/deltachat-cursed";
-    license = licenses.gpl3Plus;
-    mainProgram = "curseddelta";
-    maintainers = with maintainers; [ dotlambda ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 76793711ae24..576b5c472c58 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -361,6 +361,7 @@ mapAliases {
   deadpixi-sam = deadpixi-sam-unstable;
 
   debugedit-unstable = throw "'debugedit-unstable' has been renamed to/replaced by 'debugedit'"; # Converted to throw 2024-10-17
+  deltachat-cursed = arcanechat-tui; # added 2025-02-25
   deltachat-electron = throw "'deltachat-electron' has been renamed to/replaced by 'deltachat-desktop'"; # Converted to throw 2024-10-17
 
   demjson = with python3Packages; toPythonApplication demjson; # Added 2022-01-18
