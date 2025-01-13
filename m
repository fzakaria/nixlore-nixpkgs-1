From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gitui: refactor
Date: Mon, 13 Jan 2025 23:17:02 +0000
Message-ID: <373583.patch.99ebeee1c870@nixpkgs.nixlore.dev>
In-Reply-To: <373583@nixpkgs.nixlore.dev>
References: <373583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373583/commits/99ebeee1c870fcd498aa7f9e6f65a66a7520c809
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitui/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gitui/package.nix b/pkgs/by-name/gi/gitui/package.nix
index 4eaa81d68fa8..7b1111bdec6b 100644
--- a/pkgs/by-name/gi/gitui/package.nix
+++ b/pkgs/by-name/gi/gitui/package.nix
@@ -9,10 +9,12 @@
   xclip,
   darwin,
 }:
-
-rustPlatform.buildRustPackage rec {
+let
   pname = "gitui";
   version = "0.26.3";
+in
+rustPlatform.buildRustPackage {
+  inherit pname version;
 
   src = fetchFromGitHub {
     owner = "extrawurst";
@@ -55,11 +57,11 @@ rustPlatform.buildRustPackage rec {
   ];
 
   meta = {
+    changelog = "https://github.com/extrawurst/gitui/blob/v${version}/CHANGELOG.md";
     description = "Blazing fast terminal-ui for Git written in Rust";
     homepage = "https://github.com/extrawurst/gitui";
-    changelog = "https://github.com/extrawurst/gitui/blob/v${version}/CHANGELOG.md";
-    mainProgram = "gitui";
     license = lib.licenses.mit;
+    mainProgram = "gitui";
     maintainers = with lib.maintainers; [
       Br1ght0ne
       yanganto
