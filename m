From: "Ashish" <ashish.is@lostca.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] vaultwarden.webvault: unbreak on aarch64 (#327019)
Date: Mon, 11 Nov 2024 18:11:21 +0000
Message-ID: <355247.patch.476f5072a603@nixpkgs.nixlore.dev>
In-Reply-To: <355247@nixpkgs.nixlore.dev>
References: <355247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355247/commits/476f5072a6034bdf6c376fb592bd279bcecb5bfa
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74535e9a5c057f4f4d85310657904627bc821c1b)
---
 pkgs/tools/security/vaultwarden/webvault.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/vaultwarden/webvault.nix b/pkgs/tools/security/vaultwarden/webvault.nix
index 255e0bdc4842..a20ce16cec5c 100644
--- a/pkgs/tools/security/vaultwarden/webvault.nix
+++ b/pkgs/tools/security/vaultwarden/webvault.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , git
 , nixosTests
-, python3
+, python311
 , vaultwarden
 }:
 
@@ -37,7 +37,8 @@ in buildNpmPackage rec {
   '';
 
   nativeBuildInputs = [
-    python3
+    # signalr through gyp wants to import distutils
+    python311
   ];
 
   makeCacheWritable = true;
