From: "Mikhail Klementev" <root@dumpstack.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appvm: unstable-2021-12-20 -> 0.6
Date: Mon, 21 Apr 2025 17:29:03 +0000
Message-ID: <400576.patch.5eed2319bede@nixpkgs.nixlore.dev>
In-Reply-To: <400576@nixpkgs.nixlore.dev>
References: <400576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400576/commits/5eed2319bede7d0c840034657e33e5c31a1e37c0
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appvm/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ap/appvm/package.nix b/pkgs/by-name/ap/appvm/package.nix
index 62378c5072fe..5947b482ad9a 100644
--- a/pkgs/by-name/ap/appvm/package.nix
+++ b/pkgs/by-name/ap/appvm/package.nix
@@ -22,13 +22,13 @@ let
 in
 buildGoModule rec {
   pname = "appvm";
-  version = "unstable-2021-12-20";
+  version = "0.6";
 
   src = fetchFromGitHub {
     owner = "jollheef";
     repo = pname;
-    rev = "17f17be7846d872e7e26d5cb6759a52ea4113587";
-    sha256 = "sha256-FL5olOy1KufULyqI2dJeS0OnKzC3LfPWxnia2i4f4yY=";
+    tag = "v${version}";
+    sha256 = "sha256-n+YputGiNWSOYbwes/rjz0h3RWZONDTc8+LDc0La/KU=";
   };
 
   vendorHash = "sha256-8eU+Mf5dxL/bAMMShXvj8I1Kdd4ysBTWvgYIXwLStPI=";
@@ -45,14 +45,14 @@ buildGoModule rec {
       }"
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Nix-based app VMs";
     homepage = "https://code.dumpstack.io/tools/${pname}";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       dump_stack
       cab404
       onny
     ];
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3;
   };
 }
