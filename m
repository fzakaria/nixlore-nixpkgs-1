From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] animdl: move to pkgs/by-name
Date: Thu, 05 Jun 2025 23:15:20 +0000
Message-ID: <414371.patch.a261f9d0c52d@nixpkgs.nixlore.dev>
In-Reply-To: <414371@nixpkgs.nixlore.dev>
References: <414371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414371/commits/a261f9d0c52d0d2ceb431039fbba911898281575
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0726017b4fcf2bece2d8702a6300092589ef57ab)
---
 pkgs/applications/video/animdl/default.nix | 81 ----------------------
 pkgs/by-name/an/animdl/package.nix         | 66 ++++++++++++++++++
 pkgs/top-level/all-packages.nix            |  2 -
 3 files changed, 66 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/video/animdl/default.nix
 create mode 100644 pkgs/by-name/an/animdl/package.nix

diff --git a/pkgs/applications/video/animdl/default.nix b/pkgs/applications/video/animdl/default.nix
deleted file mode 100644
index ca7e3abec0ed..000000000000
--- a/pkgs/applications/video/animdl/default.nix
+++ /dev/null
@@ -1,81 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchFromGitHub,
-  poetry-core,
-  anchor-kr,
-  anitopy,
-  click,
-  cssselect,
-  httpx,
-  lxml,
-  packaging,
-  pkginfo,
-  pycryptodomex,
-  pyyaml,
-  regex,
-  rich,
-  tqdm,
-  yarl,
-}:
-buildPythonApplication {
-  pname = "animdl";
-  version = "1.7.27";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "justfoolingaround";
-    repo = "animdl";
-    # Using the commit hash because upstream does not have releases. https://github.com/justfoolingaround/animdl/issues/277
-    rev = "c7c3b79198e66695e0bbbc576f9d9b788616957f";
-    hash = "sha256-kn6vCCFhJNlruxoO+PTHVIwTf1E5j1aSdBhrFuGzUq4=";
-  };
-
-  pythonRemoveDeps = [
-    "comtypes" # windows only
-  ];
-
-  pythonRelaxDeps = [
-    "cssselect"
-    "httpx"
-    "lxml"
-    "packaging"
-    "pycryptodomex"
-    "regex"
-    "rich"
-    "tqdm"
-    "yarl"
-  ];
-
-  build-system = [
-    poetry-core
-  ];
-
-  dependencies = [
-    anchor-kr
-    anitopy
-    click
-    cssselect
-    httpx
-    lxml
-    packaging
-    pkginfo
-    pycryptodomex
-    pyyaml
-    regex
-    rich
-    tqdm
-    yarl
-  ];
-
-  doCheck = true;
-
-  meta = with lib; {
-    description = "Highly efficient, powerful and fast anime scraper";
-    homepage = "https://github.com/justfoolingaround/animdl";
-    license = licenses.gpl3Only;
-    mainProgram = "animdl";
-    maintainers = with maintainers; [ passivelemon ];
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/by-name/an/animdl/package.nix b/pkgs/by-name/an/animdl/package.nix
new file mode 100644
index 000000000000..28a2ecab20fd
--- /dev/null
+++ b/pkgs/by-name/an/animdl/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+python3Packages.buildPythonApplication {
+  pname = "animdl";
+  version = "1.7.27";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "justfoolingaround";
+    repo = "animdl";
+    # Using the commit hash because upstream does not have releases. https://github.com/justfoolingaround/animdl/issues/277
+    rev = "c7c3b79198e66695e0bbbc576f9d9b788616957f";
+    hash = "sha256-kn6vCCFhJNlruxoO+PTHVIwTf1E5j1aSdBhrFuGzUq4=";
+  };
+
+  pythonRemoveDeps = [
+    "comtypes" # windows only
+  ];
+
+  pythonRelaxDeps = [
+    "cssselect"
+    "httpx"
+    "lxml"
+    "packaging"
+    "pycryptodomex"
+    "regex"
+    "rich"
+    "tqdm"
+    "yarl"
+  ];
+
+  build-system = with python3Packages; [
+    poetry-core
+  ];
+
+  dependencies = with python3Packages; [
+    anchor-kr
+    anitopy
+    click
+    cssselect
+    httpx
+    lxml
+    packaging
+    pkginfo
+    pycryptodomex
+    pyyaml
+    regex
+    rich
+    tqdm
+    yarl
+  ];
+
+  doCheck = true;
+
+  meta = with lib; {
+    description = "Highly efficient, powerful and fast anime scraper";
+    homepage = "https://github.com/justfoolingaround/animdl";
+    license = licenses.gpl3Only;
+    mainProgram = "animdl";
+    maintainers = with maintainers; [ passivelemon ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ad800ead8ce3..8f5fe3c98a04 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16973,8 +16973,6 @@ with pkgs;
 
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
 
-  animdl = python3Packages.callPackage ../applications/video/animdl { };
-
   dillo = callPackage ../by-name/di/dillo/package.nix {
     fltk = fltk13;
   };
