From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spicetify-cli: make use of finalAttrs
Date: Tue, 15 Apr 2025 17:42:43 +0000
Message-ID: <398928.patch.cc3ee8fdfb93@nixpkgs.nixlore.dev>
In-Reply-To: <398928@nixpkgs.nixlore.dev>
References: <398928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398928/commits/cc3ee8fdfb934f02b3a1134c66d93897e4e5b5b8
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spicetify-cli/package.nix | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sp/spicetify-cli/package.nix b/pkgs/by-name/sp/spicetify-cli/package.nix
index be7a97d4b719..a3371df2ddec 100644
--- a/pkgs/by-name/sp/spicetify-cli/package.nix
+++ b/pkgs/by-name/sp/spicetify-cli/package.nix
@@ -6,17 +6,14 @@
   replaceVars,
   spicetify-cli,
 }:
-let
-  version = "2.39.6";
-in
-buildGoModule {
+buildGoModule (finalAttrs: {
   pname = "spicetify-cli";
-  inherit version;
+  version = "2.39.6";
 
   src = fetchFromGitHub {
     owner = "spicetify";
     repo = "cli";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-rdyHVHKVgl9fOviFYQuXY8Ko+/XwpKlKDfriQAgkusE=";
   };
 
@@ -24,13 +21,13 @@ buildGoModule {
 
   ldflags = [
     "-s -w"
-    "-X 'main.version=${version}'"
+    "-X 'main.version=${finalAttrs.version}'"
   ];
 
   patches = [
     # Stops spicetify from attempting to fetch a newer css-map.json
     (replaceVars ./version.patch {
-      inherit version;
+      inherit (finalAttrs) version;
     })
   ];
 
@@ -64,4 +61,4 @@ buildGoModule {
     ];
     mainProgram = "spicetify";
   };
-}
+})
