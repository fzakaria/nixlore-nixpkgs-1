From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aw-core: 0.5.16 -> 0.5.17
Date: Mon, 30 Sep 2024 17:48:33 +0000
Message-ID: <345565.patch.e47c457a9167@nixpkgs.nixlore.dev>
In-Reply-To: <345565@nixpkgs.nixlore.dev>
References: <345565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345565/commits/e47c457a91676ab347093ff1bffd4194f36e3731
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aw-core/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
index 84b13c6f100d..591c862597d5 100644
--- a/pkgs/development/python-modules/aw-core/default.nix
+++ b/pkgs/development/python-modules/aw-core/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "aw-core";
-  version = "0.5.16";
+  version = "0.5.17";
 
   format = "pyproject";
 
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "ActivityWatch";
     repo = "aw-core";
     rev = "v${version}";
-    sha256 = "sha256-7xT7bOGzH5G4WpgNo8pDyiQqX0dWNLNHpgssozUa9kQ=";
+    sha256 = "sha256-bKxf+fqm+6V3JgDluKVpqq5hRL3Z+x8SHMRQmNe8vUA=";
   };
 
   disabled = pythonOlder "3.8";
@@ -51,7 +51,6 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [
     "platformdirs"
-    "iso8601"
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -65,11 +64,11 @@ buildPythonPackage rec {
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  meta = with lib; {
+  meta = {
     description = "Core library for ActivityWatch";
     mainProgram = "aw-cli";
     homepage = "https://github.com/ActivityWatch/aw-core";
-    maintainers = with maintainers; [ huantian ];
-    license = licenses.mpl20;
+    maintainers = with lib.maintainers; [ huantian ];
+    license = lib.licenses.mpl20;
   };
 }
