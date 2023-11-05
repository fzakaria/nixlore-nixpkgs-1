From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pyqtwebengine: use python.pythonOnBuildForHost
Date: Sun, 05 Nov 2023 04:32:25 +0000
Message-ID: <265570.patch.6adef3f43eef@nixpkgs.nixlore.dev>
In-Reply-To: <265570@nixpkgs.nixlore.dev>
References: <265570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265570/commits/6adef3f43eefd71c96dd9c4f5c1764d02e99808b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqtwebengine/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pyqtwebengine/default.nix b/pkgs/development/python-modules/pyqtwebengine/default.nix
index 71abe839a789..9dc076a5e8d1 100644
--- a/pkgs/development/python-modules/pyqtwebengine/default.nix
+++ b/pkgs/development/python-modules/pyqtwebengine/default.nix
@@ -33,7 +33,7 @@ in buildPythonPackage (rec {
   ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
     sip
   ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    buildPackages.python3Packages.sip
+    python.pythonOnBuildForHost.pkgs.sip
   ] ++ [
     qtbase
     qtsvg
