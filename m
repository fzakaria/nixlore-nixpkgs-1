From: =?utf-8?q?=E2=80=AErekc=C3=A4H_nitraM=E2=80=AE?= <spamfaenger@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] poco: switch to writableTmpDirAsHomeHook for a writeable home directory during tests
Date: Sat, 15 Mar 2025 14:41:08 +0000
Message-ID: <390150.patch.7a7ab988d1df@nixpkgs.nixlore.dev>
In-Reply-To: <390150@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150/commits/7a7ab988d1df2b65feca50c7b8432767e5bff039
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/poco/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index 76ca801893f0..2788a418ac49 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -13,6 +13,7 @@
   openssl,
   unixODBC,
   libmysqlclient,
+  writableTmpDirAsHomeHook,
 }:
 
 stdenv.mkDerivation rec {
@@ -93,10 +94,10 @@ stdenv.mkDerivation rec {
     ];
 
   doCheck = true;
-  preCheck = ''
+  nativeCheckInputs = [
     # workaround for some tests trying to write to /homeless-shelter
-    export HOME=$(mktemp -d)
-  '';
+    writableTmpDirAsHomeHook
+  ];
 
   postFixup = ''
     grep -rlF INTERFACE_INCLUDE_DIRECTORIES "$dev/lib/cmake/Poco" | while read -r f; do
