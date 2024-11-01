From: "Bruno Rodrigues" <bruno@brodrigues.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/26] rPackages.pingr: fixed build
Date: Fri, 01 Nov 2024 00:23:48 +0000
Message-ID: <352754.patch.ccae0fb542f1@nixpkgs.nixlore.dev>
In-Reply-To: <352754@nixpkgs.nixlore.dev>
References: <352754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352754/commits/ccae0fb542f198a04333f842d677956a5eb1ff44
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c121eed1ba15..9c6c7b32f75d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1166,6 +1166,10 @@ let
       postPatch = "patchShebangs configure";
     });
 
+    pingr = old.pingr.overrideAttrs (_: {
+      postPatch = "patchShebangs configure";
+    });
+
     heck = old.heck.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
