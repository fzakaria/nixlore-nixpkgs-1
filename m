From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dprint-plugins: fix updater with filling pname and version
Date: Fri, 04 Apr 2025 10:44:21 +0000
Message-ID: <395998.patch.9d18594a7967@nixpkgs.nixlore.dev>
In-Reply-To: <395998@nixpkgs.nixlore.dev>
References: <395998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395998/commits/9d18594a79676a66729cc48831a5ce4bfede52a9
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dprint/plugins/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dp/dprint/plugins/default.nix b/pkgs/by-name/dp/dprint/plugins/default.nix
index cefe95973b8d..0c0d2ab0b492 100644
--- a/pkgs/by-name/dp/dprint/plugins/default.nix
+++ b/pkgs/by-name/dp/dprint/plugins/default.nix
@@ -13,7 +13,12 @@ let
       maintainers ? [ lib.maintainers.phanirithvij ],
     }:
     fetchurl {
-      inherit hash url;
+      inherit
+        hash
+        url
+        pname
+        version
+        ;
       name = "${pname}-${version}.wasm";
       meta = {
         inherit
