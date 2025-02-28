From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.prqlr: fixed build
Date: Fri, 28 Feb 2025 23:16:15 +0000
Message-ID: <385934.patch.f844914928b1@nixpkgs.nixlore.dev>
In-Reply-To: <385934@nixpkgs.nixlore.dev>
References: <385934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385934/commits/f844914928b1022d8a9c7a22df66c523690bb895
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4fdf10261125..36a2594a0722 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -450,6 +450,7 @@ let
     PKI = [ pkgs.openssl.dev ];
     png = [ pkgs.libpng.dev ];
     protolite = [ pkgs.protobuf ];
+    prqlr = with pkgs; [ cargo rustc ];
     R2SWF = with pkgs; [ zlib libpng freetype.dev ];
     RAppArmor = [ pkgs.libapparmor ];
     rapportools = [ pkgs.which ];
@@ -1165,6 +1166,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+   prqlr = old.prqlr.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
     pingr = old.pingr.overrideAttrs (_: {
       postPatch = "patchShebangs configure";
     });
