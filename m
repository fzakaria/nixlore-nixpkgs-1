From: "PopeRigby" <poperigby@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] Use finalAttrs
Date: Wed, 11 Sep 2024 19:56:04 +0000
Message-ID: <341239.patch.992670d21767@nixpkgs.nixlore.dev>
In-Reply-To: <341239@nixpkgs.nixlore.dev>
References: <341239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341239/commits/992670d21767ffabe03df62a37eb9f9aca0980ab
X-GitHub-Login: poperigby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tacent/package.nix     | 8 ++++----
 pkgs/by-name/ta/tacentview/package.nix | 8 ++++----
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ta/tacent/package.nix b/pkgs/by-name/ta/tacent/package.nix
index 00c343496569..e6f38531bd55 100644
--- a/pkgs/by-name/ta/tacent/package.nix
+++ b/pkgs/by-name/ta/tacent/package.nix
@@ -6,14 +6,14 @@
   stdenv,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tacent";
   version = "0.8.18";
 
   src = fetchFromGitHub {
     owner = "bluescan";
     repo = "tacent";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-z8VuJS8OaVw5CeO/udvBEmcURKIy1oWVYUv6Ai8lTI8=";
   };
 
@@ -29,9 +29,9 @@ stdenv.mkDerivation rec {
       containers, image loading/saving, image quantization/filtering, command-line parsing, etc.
     '';
     homepage = "https://github.com/bluescan/tacent";
-    changelog = "https://github.com/bluescan/tacent/releases/tag/v${version}";
+    changelog = "https://github.com/bluescan/tacent/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ PopeRigby ];
     platforms = lib.platforms.linux;
   };
-}
+})
diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
index 9d1a19b41ca2..358b140573b3 100644
--- a/pkgs/by-name/ta/tacentview/package.nix
+++ b/pkgs/by-name/ta/tacentview/package.nix
@@ -12,14 +12,14 @@
   zenity,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tacentview";
   version = "1.0.46";
 
   src = fetchFromGitHub {
     owner = "bluescan";
     repo = "tacentview";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-d4A26p1hmkYEZ+h6kRbHHr4QmAc3PMe3qYdkeKIRGkU=";
   };
 
@@ -61,10 +61,10 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Image and texture viewer";
     homepage = "https://github.com/bluescan/tacentview";
-    changelog = "https://github.com/bluescan/tacentview/releases/tag/v${version}";
+    changelog = "https://github.com/bluescan/tacentview/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [ PopeRigby ];
     mainProgram = "tacentview";
     platforms = with lib.platforms; linux ++ windows;
   };
-}
+})
