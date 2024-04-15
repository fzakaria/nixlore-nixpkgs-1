From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] twitch-dl: migrate to pkgs/by-name
Date: Mon, 15 Apr 2024 12:46:12 +0000
Message-ID: <304263.patch.86be7391aa27@nixpkgs.nixlore.dev>
In-Reply-To: <304263@nixpkgs.nixlore.dev>
References: <304263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304263/commits/86be7391aa273f5f652dd4d2d9595d5e643eaeca
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tw/twitch-dl/package.nix | 54 +++++++++++++++++++++++++++
 pkgs/tools/misc/twitch-dl/default.nix | 54 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 -
 3 files changed, 54 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/tw/twitch-dl/package.nix
 delete mode 100644 pkgs/tools/misc/twitch-dl/default.nix

diff --git a/pkgs/by-name/tw/twitch-dl/package.nix b/pkgs/by-name/tw/twitch-dl/package.nix
new file mode 100644
index 000000000000..15a3e262e575
--- /dev/null
+++ b/pkgs/by-name/tw/twitch-dl/package.nix
@@ -0,0 +1,54 @@
+{ lib
+, fetchFromGitHub
+, python3Packages
+, installShellFiles
+, scdoc
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "twitch-dl";
+  version = "2.1.4";
+
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ihabunek";
+    repo = "twitch-dl";
+    rev = "refs/tags/${version}";
+    hash = "sha256-0mITsNQQWG6lVQSxnDdU4ta548AR9q+zs/E96uwtG/U=";
+  };
+
+  nativeCheckInputs = [
+    installShellFiles
+    python3Packages.pytestCheckHook
+    scdoc
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    httpx
+    m3u8
+  ];
+
+  disabledTestPaths = [
+    # Requires network access
+    "tests/test_api.py"
+  ];
+
+  pythonImportsCheck = [
+    "twitchdl"
+  ];
+
+  postInstall = ''
+    scdoc < twitch-dl.1.scd > twitch-dl.1
+    installManPage twitch-dl.1
+  '';
+
+  meta = with lib; {
+    description = "CLI tool for downloading videos from Twitch";
+    homepage = "https://github.com/ihabunek/twitch-dl";
+    changelog = "https://github.com/ihabunek/twitch-dl/blob/${version}/CHANGELOG.md";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ marsam ];
+    mainProgram = "twitch-dl";
+  };
+}
diff --git a/pkgs/tools/misc/twitch-dl/default.nix b/pkgs/tools/misc/twitch-dl/default.nix
deleted file mode 100644
index 15a3e262e575..000000000000
--- a/pkgs/tools/misc/twitch-dl/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3Packages
-, installShellFiles
-, scdoc
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "twitch-dl";
-  version = "2.1.4";
-
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "ihabunek";
-    repo = "twitch-dl";
-    rev = "refs/tags/${version}";
-    hash = "sha256-0mITsNQQWG6lVQSxnDdU4ta548AR9q+zs/E96uwtG/U=";
-  };
-
-  nativeCheckInputs = [
-    installShellFiles
-    python3Packages.pytestCheckHook
-    scdoc
-  ];
-
-  propagatedBuildInputs = with python3Packages; [
-    httpx
-    m3u8
-  ];
-
-  disabledTestPaths = [
-    # Requires network access
-    "tests/test_api.py"
-  ];
-
-  pythonImportsCheck = [
-    "twitchdl"
-  ];
-
-  postInstall = ''
-    scdoc < twitch-dl.1.scd > twitch-dl.1
-    installManPage twitch-dl.1
-  '';
-
-  meta = with lib; {
-    description = "CLI tool for downloading videos from Twitch";
-    homepage = "https://github.com/ihabunek/twitch-dl";
-    changelog = "https://github.com/ihabunek/twitch-dl/blob/${version}/CHANGELOG.md";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ marsam ];
-    mainProgram = "twitch-dl";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45ac70caa80e..7a3506716ed1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14049,8 +14049,6 @@ with pkgs;
 
   twitch-chat-downloader = python3Packages.callPackage ../applications/misc/twitch-chat-downloader { };
 
-  twitch-dl = callPackage ../tools/misc/twitch-dl { };
-
   twitterBootstrap = callPackage ../development/web/twitter-bootstrap { };
 
   twspace-crawler = callPackage ../tools/misc/twspace-crawler { };
