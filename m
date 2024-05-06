From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.hid: replace sed with substituteInPlace
Date: Mon, 06 May 2024 10:39:48 +0000
Message-ID: <309530.patch.48139290e1b6@nixpkgs.nixlore.dev>
In-Reply-To: <309530@nixpkgs.nixlore.dev>
References: <309530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309530/commits/48139290e1b66ecd1817460a06325b14054ace14
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hid/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hid/default.nix b/pkgs/development/python-modules/hid/default.nix
index deb4006dfe78..f039eed1d9dc 100644
--- a/pkgs/development/python-modules/hid/default.nix
+++ b/pkgs/development/python-modules/hid/default.nix
@@ -22,7 +22,8 @@ buildPythonPackage rec {
  postPatch = ''
     hidapi=${hidapi}/lib/
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
-    sed -i -e "s|libhidapi|$hidapi/libhidapi|" hid/__init__.py
+    substituteInPlace hid/__init__.py \
+      --replace-fail libhidapi ${hidapi}/lib/libhidapi
   '';
 
   meta = with lib; {
