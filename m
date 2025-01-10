From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lla: 0.3.7 -> 0.3.10, update meta
Date: Fri, 10 Jan 2025 09:57:46 +0000
Message-ID: <372611.patch.6597e80db9db@nixpkgs.nixlore.dev>
In-Reply-To: <372611@nixpkgs.nixlore.dev>
References: <372611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372611/commits/6597e80db9db3eb02f3fba29eb26def014ccff19
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/lla/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ll/lla/package.nix b/pkgs/by-name/ll/lla/package.nix
index 5112d1aa4609..eba0f6a127e2 100644
--- a/pkgs/by-name/ll/lla/package.nix
+++ b/pkgs/by-name/ll/lla/package.nix
@@ -7,22 +7,22 @@
   nix-update-script,
 }:
 let
-  version = "0.3.7";
+  version = "0.3.10";
 in
 rustPlatform.buildRustPackage {
   pname = "lla";
   inherit version;
 
   src = fetchFromGitHub {
-    owner = "triyanox";
+    owner = "chaqchase";
     repo = "lla";
     tag = "v${version}";
-    hash = "sha256-8BnYLC5SGFvk9srRyLxflDgfVbbGMSHXBOjXQLMLIi8=";
+    hash = "sha256-/6p23JW3ZaSuDf34IWcTggR92/zUTMRerQ32bTsRujo=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
-  cargoHash = "sha256-H/BnJiR9+wcddAEWkKaqamTEDgjTUOMq1AiGWQAfjDM=";
+  cargoHash = "sha256-U0peFuyWZ0RP1Chtj7WY646fIQ8Q+HB2gtnhTO3hhiM=";
 
   cargoBuildFlags = [ "--workspace" ];
 
@@ -37,13 +37,15 @@ rustPlatform.buildRustPackage {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Modern alternative to ls";
+    description = "Blazing-fast `ls` replacement with superpowers";
     longDescription = ''
-      `lla` is a high-performance, extensible alternative to the traditional ls command, written in Rust.
-      It offers enhanced functionality, customizable output, and a plugin system for extended capabilities.
+      `lla` is a modern `ls` replacement that transforms how developers interact with their filesystem.
+      Built with Rust's performance capabilities and designed with user experience in mind,
+      `lla` combines the familiarity of ls with powerful features like specialized views,
+      Git integration, and a robust plugin system with an extensible list of plugins to add more functionality.
     '';
-    homepage = "https://github.com/triyanox/lla";
-    changelog = "https://github.com/triyanox/lla/blob/refs/tags/v${version}/CHANGELOG.md";
+    homepage = "https://lla.chaqchase.com";
+    changelog = "https://github.com/chaqchase/lla/blob/refs/tags/v${version}/CHANGELOG.md";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ pluiedev ];
     platforms = lib.platforms.unix;
