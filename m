From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mov-cli: migrate to by-name
Date: Sun, 28 Jan 2024 17:57:20 +0000
Message-ID: <284587.patch.60132635d458@nixpkgs.nixlore.dev>
In-Reply-To: <284587@nixpkgs.nixlore.dev>
References: <284587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284587/commits/60132635d4584476212d38a8bff14a366dd8a591
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mov-cli/default.nix | 64 ---------------------
 pkgs/by-name/mo/mov-cli/package.nix         | 64 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 -
 3 files changed, 64 insertions(+), 66 deletions(-)
 delete mode 100644 pkgs/applications/video/mov-cli/default.nix
 create mode 100644 pkgs/by-name/mo/mov-cli/package.nix

diff --git a/pkgs/applications/video/mov-cli/default.nix b/pkgs/applications/video/mov-cli/default.nix
deleted file mode 100644
index 5fab5f9d5588..000000000000
--- a/pkgs/applications/video/mov-cli/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib
-, fetchFromGitHub
-, ffmpeg
-, fzf
-, mpv
-, python3
-}:
-
-let
-  pname = "mov-cli";
-  version = "1.5.4";
-in
-python3.pkgs.buildPythonPackage {
-  inherit pname version;
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "mov-cli";
-    repo = "mov-cli";
-    rev = version;
-    hash = "sha256-WhoP4FcoO9+O9rfpC3oDQkVIpVOqxfdLRygHgf1O01g=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    beautifulsoup4
-    click
-    colorama
-    httpx
-    krfzf-py
-    lxml
-    poetry-core
-    pycrypto
-    setuptools
-    six
-    tldextract
-  ];
-
-  nativeBuildInputs = [
-    python3.pkgs.pythonRelaxDepsHook
-  ];
-
-  pythonRelaxDeps = [
-    "httpx"
-    "tldextract"
-  ];
-
-  makeWrapperArgs = let
-    binPath = lib.makeBinPath [
-      ffmpeg
-      fzf
-      mpv
-    ];
-  in [
-    "--prefix PATH : ${binPath}"
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/mov-cli/mov-cli";
-    description = "A cli tool to browse and watch movies";
-    license = with lib.licenses; [ gpl3Only ];
-    mainProgram = "mov-cli";
-    maintainers = with lib.maintainers; [ baitinq ];
-  };
-}
diff --git a/pkgs/by-name/mo/mov-cli/package.nix b/pkgs/by-name/mo/mov-cli/package.nix
new file mode 100644
index 000000000000..5fab5f9d5588
--- /dev/null
+++ b/pkgs/by-name/mo/mov-cli/package.nix
@@ -0,0 +1,64 @@
+{ lib
+, fetchFromGitHub
+, ffmpeg
+, fzf
+, mpv
+, python3
+}:
+
+let
+  pname = "mov-cli";
+  version = "1.5.4";
+in
+python3.pkgs.buildPythonPackage {
+  inherit pname version;
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mov-cli";
+    repo = "mov-cli";
+    rev = version;
+    hash = "sha256-WhoP4FcoO9+O9rfpC3oDQkVIpVOqxfdLRygHgf1O01g=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    beautifulsoup4
+    click
+    colorama
+    httpx
+    krfzf-py
+    lxml
+    poetry-core
+    pycrypto
+    setuptools
+    six
+    tldextract
+  ];
+
+  nativeBuildInputs = [
+    python3.pkgs.pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    "httpx"
+    "tldextract"
+  ];
+
+  makeWrapperArgs = let
+    binPath = lib.makeBinPath [
+      ffmpeg
+      fzf
+      mpv
+    ];
+  in [
+    "--prefix PATH : ${binPath}"
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mov-cli/mov-cli";
+    description = "A cli tool to browse and watch movies";
+    license = with lib.licenses; [ gpl3Only ];
+    mainProgram = "mov-cli";
+    maintainers = with lib.maintainers; [ baitinq ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ca3e58a5846f..fb783d496cab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -258,8 +258,6 @@ with pkgs;
 
   ariang = callPackage ../servers/ariang { };
 
-  mov-cli = callPackage ../applications/video/mov-cli { };
-
   ani-cli = callPackage ../applications/video/ani-cli { };
 
   dra-cla = callPackage ../applications/video/dra-cla { };
