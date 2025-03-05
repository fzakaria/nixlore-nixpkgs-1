From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.aioaudiobookshelf: init at 0.1.4
Date: Wed, 05 Mar 2025 20:30:11 +0000
Message-ID: <387392.patch.fed188c3516b@nixpkgs.nixlore.dev>
In-Reply-To: <387392@nixpkgs.nixlore.dev>
References: <387392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387392/commits/fed188c3516b8f0111653375ce1870aac4731d31
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aioaudiobookshelf/default.nix             | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioaudiobookshelf/default.nix

diff --git a/pkgs/development/python-modules/aioaudiobookshelf/default.nix b/pkgs/development/python-modules/aioaudiobookshelf/default.nix
new file mode 100644
index 000000000000..e89fc1f99b57
--- /dev/null
+++ b/pkgs/development/python-modules/aioaudiobookshelf/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  aiohttp,
+  mashumaro,
+  python-socketio,
+}:
+
+buildPythonPackage rec {
+  pname = "aioaudiobookshelf";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "aioaudiobookshelf";
+    tag = version;
+    hash = "sha256-rUd8TwmQDeMxXu7/UBnN426N+BMas2u6RNpTBXa3/5g=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    mashumaro
+    python-socketio
+  ];
+
+  pythonImportsCheck = [
+    "aioaudiobookshelf"
+  ];
+
+  meta = {
+    description = "Async python library to interact with Audiobookshelf";
+    homepage = "https://github.com/music-assistant/aioaudiobookshelf";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 000ba7645a60..d781f386f10b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -185,6 +185,8 @@ self: super: with self; {
 
   aioasuswrt = callPackage ../development/python-modules/aioasuswrt { };
 
+  aioaudiobookshelf = callPackage ../development/python-modules/aioaudiobookshelf { };
+
   aioautomower = callPackage ../development/python-modules/aioautomower { };
 
   aioazuredevops = callPackage ../development/python-modules/aioazuredevops { };
