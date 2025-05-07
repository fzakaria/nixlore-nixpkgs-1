From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] catspeak: optimize evaluation
Date: Wed, 07 May 2025 14:01:37 +0000
Message-ID: <404932.patch.dbc67632b917@nixpkgs.nixlore.dev>
In-Reply-To: <404932@nixpkgs.nixlore.dev>
References: <404932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404932/commits/dbc67632b917d2f3a4ec9d37192afb10352a53e2
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ca/catspeak/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ca/catspeak/package.nix b/pkgs/by-name/ca/catspeak/package.nix
index d0f316a5c523..9aaa7de3cae8 100644
--- a/pkgs/by-name/ca/catspeak/package.nix
+++ b/pkgs/by-name/ca/catspeak/package.nix
@@ -4,24 +4,24 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "catspeak";
   version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "SchweGELBin";
     repo = "catspeak";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-2NYYnhIsfE889fvbTimPVTy6dCR+i/1WaGT4Dhfuyno=";
   };
 
   cargoHash = "sha256-8PATds7OaD7/8FQ6XDKrCMdTcpZwi453UYq9dX/sSBk=";
 
-  meta = with lib; {
+  meta = {
     description = "A cowsay like program of a speaking cat, written in rust.";
     homepage = "https://github.com/SchweGELBin/catspeak";
-    changelog = "https://github.com/SchweGELBin/catspeak/blob/main/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ SchweGELBin ];
+    changelog = "https://github.com/SchweGELBin/catspeak/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ SchweGELBin ];
   };
-}
+})
