From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ltpycld2: fixup build with gcc14
Date: Sun, 29 Dec 2024 14:12:11 +0000
Message-ID: <369135.patch.abd35c43330a@nixpkgs.nixlore.dev>
In-Reply-To: <369135@nixpkgs.nixlore.dev>
References: <369135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369135/commits/abd35c43330a11d8e4d7c4df81d9eddb7248319d
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ltpycld2/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ltpycld2/default.nix b/pkgs/development/python-modules/ltpycld2/default.nix
index 510259d72d6e..35063a66a5be 100644
--- a/pkgs/development/python-modules/ltpycld2/default.nix
+++ b/pkgs/development/python-modules/ltpycld2/default.nix
@@ -21,11 +21,14 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pycld2" ];
 
-  meta = with lib; {
+  # Fix build with gcc14
+  # https://github.com/aboSamoor/pycld2/pull/62
+  env.NIX_CFLAGS_COMPILE = "-Wno-narrowing";
+
+  meta = {
     description = "Python bindings around Google Chromium's embedded compact language detection library (CLD2)";
     homepage = "https://github.com/LibreTranslate/pycld2";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ misuzu ];
-    broken = stdenv.hostPlatform.isDarwin;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ misuzu ];
   };
 }
