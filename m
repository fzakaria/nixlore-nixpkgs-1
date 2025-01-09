From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.wolf-comm: init at 0.0.19
Date: Thu, 09 Jan 2025 16:02:20 +0000
Message-ID: <372417.patch.83d9e485eec0@nixpkgs.nixlore.dev>
In-Reply-To: <372417@nixpkgs.nixlore.dev>
References: <372417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372417/commits/83d9e485eec0b2b4673ddeea97490a6d6ce8be5b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wolf-comm/default.nix      | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/wolf-comm/default.nix

diff --git a/pkgs/development/python-modules/wolf-comm/default.nix b/pkgs/development/python-modules/wolf-comm/default.nix
new file mode 100644
index 000000000000..cf76ad8dd6a1
--- /dev/null
+++ b/pkgs/development/python-modules/wolf-comm/default.nix
@@ -0,0 +1,47 @@
+{
+  aiohttp,
+  buildPythonPackage,
+  fetchFromGitHub,
+  httpx,
+  lib,
+  lxml,
+  pkce,
+  setuptools,
+  shortuuid,
+}:
+
+buildPythonPackage rec {
+  pname = "wolf-comm";
+  version = "0.0.19";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "janrothkegel";
+    repo = "wolf-comm";
+    tag = version;
+    hash = "sha256-majkiDGyR6qHMi6VmlopWAJK7rXPPR5TeAw6gPjiCw8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+    httpx
+    lxml
+    pkce
+    shortuuid
+  ];
+
+  pythonImportsCheck = [ "wolf_comm" ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  meta = {
+    changelog = "https://github.com/janrothkegel/wolf-comm/releases/tag/${src.tag}";
+    description = "Communicate with Wolf SmartSet Cloud";
+    homepage = "https://github.com/janrothkegel/wolf-comm";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ dotlambda ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb95cca71fc8..1938c997034a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18100,6 +18100,8 @@ self: super: with self; {
 
   wn = callPackage ../development/python-modules/wn { };
 
+  wolf-comm = callPackage ../development/python-modules/wolf-comm { };
+
   woob = callPackage ../development/python-modules/woob { };
 
   woodblock = callPackage ../development/python-modules/woodblock { };
