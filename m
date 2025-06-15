From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] barebox: support makeOverridable
Date: Sun, 15 Jun 2025 15:20:37 +0000
Message-ID: <416994.patch.0f7f6682a57b@nixpkgs.nixlore.dev>
In-Reply-To: <416994@nixpkgs.nixlore.dev>
References: <416994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416994/commits/0f7f6682a57b5510d00f9d9d6eec93a2ea4b5ad6
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make barebox overridable in the same way as u-boot.
---
 pkgs/misc/barebox/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/misc/barebox/default.nix b/pkgs/misc/barebox/default.nix
index 652d2f67a738..6d8a05da23ff 100644
--- a/pkgs/misc/barebox/default.nix
+++ b/pkgs/misc/barebox/default.nix
@@ -13,7 +13,7 @@
 }:
 
 let
-  buildBarebox =
+  buildBarebox = lib.makeOverridable (
     {
       filesToInstall,
       installDir ? "$out",
@@ -84,8 +84,8 @@ let
         }
         // extraMeta;
     }
-    // removeAttrs args [ "extraMeta" ];
-
+    // removeAttrs args [ "extraMeta" ]
+  );
 in
 {
   inherit buildBarebox;
