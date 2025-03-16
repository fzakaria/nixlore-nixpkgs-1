From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerc: use finalAttrs pattern
Date: Sun, 16 Mar 2025 17:26:37 +0000
Message-ID: <390437.patch.485a22616cbb@nixpkgs.nixlore.dev>
In-Reply-To: <390437@nixpkgs.nixlore.dev>
References: <390437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390437/commits/485a22616cbbc611109db32627de690c52176ac6
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerc/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ae/aerc/package.nix b/pkgs/by-name/ae/aerc/package.nix
index 14a25b37b414..b05f3b97c395 100644
--- a/pkgs/by-name/ae/aerc/package.nix
+++ b/pkgs/by-name/ae/aerc/package.nix
@@ -14,14 +14,14 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "aerc";
   version = "0.20.1";
 
   src = fetchFromSourcehut {
     owner = "~rjarry";
     repo = "aerc";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-IBTM3Ersm8yUCgiBLX8ozuvMEbfmY6eW5xvJD20UgRA=";
   };
 
@@ -91,7 +91,7 @@ buildGoModule rec {
   meta = {
     description = "Email client for your terminal";
     homepage = "https://aerc-mail.org/";
-    changelog = "https://git.sr.ht/~rjarry/aerc/tree/${version}/item/CHANGELOG.md";
+    changelog = "https://git.sr.ht/~rjarry/aerc/tree/${finalAttrs.version}/item/CHANGELOG.md";
     maintainers = with lib.maintainers; [
       defelo
       sikmir
@@ -100,4 +100,4 @@ buildGoModule rec {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
   };
-}
+})
