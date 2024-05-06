From: "Toast" <39011842+toast003@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] handheld-daemon: use hidapi bash variable in substituteInPlace
Date: Mon, 06 May 2024 10:39:49 +0000
Message-ID: <309530.patch.5a4e1aa2f8ab@nixpkgs.nixlore.dev>
In-Reply-To: <309530@nixpkgs.nixlore.dev>
References: <309530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309530/commits/5a4e1aa2f8abf35127b11a122130e6123a9484a0
X-GitHub-Login: toast003
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handheld-daemon/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/handheld-daemon/package.nix b/pkgs/by-name/ha/handheld-daemon/package.nix
index ad0554bec36d..7f83a4213345 100644
--- a/pkgs/by-name/ha/handheld-daemon/package.nix
+++ b/pkgs/by-name/ha/handheld-daemon/package.nix
@@ -40,11 +40,10 @@ python3.pkgs.buildPythonApplication rec {
 
     # handheld-daemon contains a fork of the python module `hid`, so this hook
     # is borrowed from the `hid` derivation.
-    substituteInPlace src/hhd/controller/lib/hid.py \
-      --replace-fail libhidapi ${hidapi}/lib/libhidapi
-
-    hidapi=${hidapi}/lib/
+    hidapi=${hidapi}/lib
     test -d $hidapi || { echo "ERROR: $hidapi doesn't exist, please update/fix this build expression."; exit 1; }
+    substituteInPlace src/hhd/controller/lib/hid.py \
+      --replace-fail libhidapi $hidapi/libhidapi
   '';
 
   postInstall = ''
