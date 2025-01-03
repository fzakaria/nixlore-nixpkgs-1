From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foo2zjs: fix cross build
Date: Fri, 03 Jan 2025 13:30:02 +0000
Message-ID: <370597.patch.7b4626721c1f@nixpkgs.nixlore.dev>
In-Reply-To: <370597@nixpkgs.nixlore.dev>
References: <370597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370597/commits/7b4626721c1f2e8ea52180bdd6ff4bbd895db7d9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foo2zjs/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foo2zjs/package.nix b/pkgs/by-name/fo/foo2zjs/package.nix
index f1c186529c0d..be8ed41f5217 100644
--- a/pkgs/by-name/fo/foo2zjs/package.nix
+++ b/pkgs/by-name/fo/foo2zjs/package.nix
@@ -19,14 +19,17 @@ stdenv.mkDerivation rec {
     sha256 = "14x3wizvncdy0xgvmcx541qanwb7bg76abygqy17bxycn1zh5r1x";
   };
 
-  buildInputs = [
-    foomatic-filters
+  nativeBuildInputs = [
     bc
+    foomatic-filters
     ghostscript
-    systemd
     vim
   ];
 
+  buildInputs = [
+    systemd
+  ];
+
   patches = [
     ./no-hardcode-fw.diff
     # Support HBPL1 printers. Updated patch based on
