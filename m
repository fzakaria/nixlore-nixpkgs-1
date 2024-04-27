From: "Yanni Papandreou" <nepo1y@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ward: fix broken build
Date: Sat, 27 Apr 2024 21:29:47 +0000
Message-ID: <307318.patch.0c4c781bec8f@nixpkgs.nixlore.dev>
In-Reply-To: <307318@nixpkgs.nixlore.dev>
References: <307318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307318/commits/0c4c781bec8f494a80ce5256dcd7d933315beab0
X-GitHub-Login: YanniPapandreou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ward/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ward/default.nix b/pkgs/development/python-modules/ward/default.nix
index b1f7345f8413..165c4d2e6241 100644
--- a/pkgs/development/python-modules/ward/default.nix
+++ b/pkgs/development/python-modules/ward/default.nix
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "darrenburns";
     repo = "ward";
     rev = "refs/tags/release%2F${version}";
-    hash = "sha256-4dEMEEPySezgw3dIcYMl56HrhyaYlql9JvtamOn7Y8g=";
+    hash = "sha256-Qc209wGrBk5rPWR6vS17w9aQyydU6U/8QBD85LbJWV0=";
   };
 
   build-system = [
@@ -36,7 +36,15 @@ buildPythonPackage rec {
     rich
     tomli
     pprintpp
-    cucumber-tag-expressions
+    (cucumber-tag-expressions.overridePythonAttrs (_: rec {
+      version = "4.1.0";
+      src = fetchFromGitHub{
+        owner = "cucumber";
+        repo = "tag-expressions";
+        rev = "refs/tags/v${version}";
+        hash = "sha256-tKvLOAHi6CMWOW4qNeLkxInqoG4KJjmj7YtFZf4Bmi4=";
+      };
+    }))
     click-default-group
     click-completion
     pluggy
