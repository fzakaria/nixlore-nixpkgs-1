From: "Auguste Baum" <auguste.apple@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] serpl: add ast-grep feature
Date: Wed, 19 Feb 2025 15:43:13 +0000
Message-ID: <383414.patch.9010d1b5343f@nixpkgs.nixlore.dev>
In-Reply-To: <383414@nixpkgs.nixlore.dev>
References: <383414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383414/commits/9010d1b5343fa9da7853282ee35a12dd447fa443
X-GitHub-Login: augustebaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes it possible to use serpl in "ast-grep" mode.
---
 pkgs/by-name/se/serpl/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/serpl/package.nix b/pkgs/by-name/se/serpl/package.nix
index 8a21f6d78432..ef54917a760d 100644
--- a/pkgs/by-name/se/serpl/package.nix
+++ b/pkgs/by-name/se/serpl/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gitUpdater,
   makeWrapper,
+  ast-grep,
   ripgrep,
 }:
 let
@@ -19,6 +20,8 @@ rustPlatform.buildRustPackage {
     hash = "sha256-koD5aFqL+XVxc5Iq3reTYIHiPm0z7hAQ4K59IfbY4Hg=";
   };
 
+  buildFeatures = [ "ast_grep" ];
+
   nativeBuildInputs = [ makeWrapper ];
 
   cargoHash = "sha256-8XYEZQfoizVmOuh0hymzMj2UDiXNkSeHqBAWOqaMY84=";
@@ -26,7 +29,12 @@ rustPlatform.buildRustPackage {
   postFixup = ''
     # Serpl needs ripgrep to function properly.
     wrapProgram $out/bin/serpl \
-      --prefix PATH : "${lib.strings.makeBinPath [ ripgrep ]}"
+      --prefix PATH : "${
+        lib.strings.makeBinPath [
+          ripgrep
+          ast-grep
+        ]
+      }"
   '';
 
   passthru.updateScript = gitUpdater { };
