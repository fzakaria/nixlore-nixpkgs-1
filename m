From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] dprint: add updateScript
Date: Sun, 10 Nov 2024 12:05:38 +0000
Message-ID: <354977.patch.ef9f08ed35e9@nixpkgs.nixlore.dev>
In-Reply-To: <354977@nixpkgs.nixlore.dev>
References: <354977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354977/commits/ef9f08ed35e96b5354435f9535f463d8d5d1409e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/dprint/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/dprint/default.nix b/pkgs/development/tools/dprint/default.nix
index 6e66d51dbe79..e39f4251843b 100644
--- a/pkgs/development/tools/dprint/default.nix
+++ b/pkgs/development/tools/dprint/default.nix
@@ -6,6 +6,7 @@
   CoreFoundation,
   Security,
   testers,
+  nix-update-script,
   dprint,
 }:
 
@@ -38,6 +39,8 @@ rustPlatform.buildRustPackage rec {
         DPRINT_CACHE_DIR="$(mktemp --directory)" dprint --version
       '';
     };
+
+    updateScript = nix-update-script { };
   };
 
   meta = with lib; {
