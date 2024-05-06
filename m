From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.hid: use hidapi bash variable in substituteInPlace
Date: Mon, 06 May 2024 10:39:50 +0000
Message-ID: <309530.patch.617c6ba62e5b@nixpkgs.nixlore.dev>
In-Reply-To: <309530@nixpkgs.nixlore.dev>
References: <309530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309530/commits/617c6ba62e5b3b020eda0b11c8de655adbd605bc
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hid/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hid/default.nix b/pkgs/development/python-modules/hid/default.nix
index f039eed1d9dc..2e033e66daee 100644
--- a/pkgs/development/python-modules/hid/default.nix
+++ b/pkgs/development/python-modules/hid/default.nix
@@ -20,10 +20,10 @@ buildPythonPackage rec {
   nativeCheckInputs = [ nose ];
 
  postPatch = ''
-    hidapi=${hidapi}/lib/
+    hidapi=${hidapi}/lib
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
     substituteInPlace hid/__init__.py \
-      --replace-fail libhidapi ${hidapi}/lib/libhidapi
+      --replace-fail libhidapi $hidapi/libhidapi
   '';
 
   meta = with lib; {
