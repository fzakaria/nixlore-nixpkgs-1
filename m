From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <koopac@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] rPackages.methylKit: fix build
Date: Tue, 04 Mar 2025 23:01:24 +0000
Message-ID: <387129.patch.d9de8139077b@nixpkgs.nixlore.dev>
In-Reply-To: <387129@nixpkgs.nixlore.dev>
References: <387129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387129/commits/d9de8139077be4147ea682ae0fcf7e84e0eabf69
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting fix from devel. Can be removed with next release
---
 pkgs/development/r-modules/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 4fdf10261125..1ec237a191b8 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1779,6 +1779,16 @@ let
       RGL_USE_NULL = "true";
     });
 
+    methylKit = old.methylKit.overrideAttrs (attrs: {
+      # resolve missing function from data.table
+      patches = [
+        (pkgs.fetchpatch {
+          url = "https://github.com/al2na/methylKit/commit/5c30347630bc064d7aefc918923f723671f35253.patch";
+          sha256 = "sha256-hwtybBmSYwVInMIEZ7i7zudJWjiRJmrD0/tU7v78pPc=";
+        })
+      ];
+    });
+
     Rrdrand = old.Rrdrand.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
 
     symengine = old.symengine.overrideAttrs (_: {
