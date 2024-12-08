From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/45] python312Packages.music-assistant-client: init at 1.0.8
Date: Sun, 08 Dec 2024 16:08:36 +0000
Message-ID: <363268.patch.9258bfa7b596@nixpkgs.nixlore.dev>
In-Reply-To: <363268@nixpkgs.nixlore.dev>
References: <363268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363268/commits/9258bfa7b596f82ad8df7fc635a6766e729476d3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../music-assistant-client/default.nix        | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/music-assistant-client/default.nix

diff --git a/pkgs/development/python-modules/music-assistant-client/default.nix b/pkgs/development/python-modules/music-assistant-client/default.nix
new file mode 100644
index 000000000000..e7fbccced448
--- /dev/null
+++ b/pkgs/development/python-modules/music-assistant-client/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  aiohttp,
+  music-assistant-models,
+  orjson,
+
+}:
+
+buildPythonPackage rec {
+  pname = "music-assistant-client";
+  version = "1.0.8";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "client";
+    rev = version;
+    hash = "sha256-QE2PQeXCAq7+iMomCZK+UmrPUApJxwKi/pzCaLJVS/4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    music-assistant-models
+    orjson
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "music_assistant_client"
+  ];
+
+  meta = {
+    description = "Python client to interact with the Music Assistant Server API";
+    homepage = "https://github.com/music-assistant/client";
+    changelog = "https://github.com/music-assistant/client/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index de2af5e2b6b2..9b6ff4f7f34f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8503,6 +8503,8 @@ self: super: with self; {
 
   muscima = callPackage ../development/python-modules/muscima { };
 
+  music-assistant-client = callPackage ../development/python-modules/music-assistant-client { };
+
   music-assistant-models = callPackage ../development/python-modules/music-assistant-models { };
 
   musicbrainzngs = callPackage ../development/python-modules/musicbrainzngs { };
