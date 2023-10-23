From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.httpuv: fix build
Date: Mon, 23 Oct 2023 22:52:33 +0000
Message-ID: <263039.patch.b0a0f9856dfd@nixpkgs.nixlore.dev>
In-Reply-To: <263039@nixpkgs.nixlore.dev>
References: <263039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263039/commits/b0a0f9856dfdc2348520e4b152ec77e5e7a44858
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8d20ce0b2861..61b155993ecb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1378,6 +1378,12 @@ let
       env.NIX_LDFLAGS = "-lfribidi -lharfbuzz";
     });
 
+    httpuv = old.httpuv.overrideAttrs (_: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
+    });
+
     ijtiff = old.ijtiff.overrideAttrs (_: {
       preConfigure = ''
         patchShebangs configure
