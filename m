From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] etlegacy-unwrapped: fix Darwin build
Date: Mon, 02 Dec 2024 11:48:11 +0000
Message-ID: <361063.patch.96aa751629d6@nixpkgs.nixlore.dev>
In-Reply-To: <361063@nixpkgs.nixlore.dev>
References: <361063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361063/commits/96aa751629d689329cde627e92a15d452e239d75
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index a3c7280b9cbe..a080a17226f0 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -2,6 +2,7 @@
 , stdenv
 , writeShellApplication
 , fetchFromGitHub
+, fetchpatch
 , cjson
 , cmake
 , git
@@ -44,6 +45,16 @@ stdenv.mkDerivation {
     hash = "sha256-k1H3irA9UVOICY3keKGVJMtBczW/b5ObyNvB7fGAcFA=";
   };
 
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    # Fix compilation on Darwin archs
+    # Reported upstream at https://github.com/etlegacy/etlegacy/pull/3005
+    # Remove this patch when the PR is merged
+    (fetchpatch {
+      url = "https://github.com/etlegacy/etlegacy/commit/2767d15c67fe0680178d9cc85ed4cf2ad1d88ad0.patch?full_index=1";
+      hash = "sha256-rGfNIWb9zohk1QJLrYg9nqw6sMvXM0IbIl9kvYXRBuk=";
+    })
+  ];
+
   nativeBuildInputs = [
     cjson
     cmake
@@ -104,6 +115,5 @@ stdenv.mkDerivation {
       gameplay is still considered unmatched by many, despite its great age.
     '';
     maintainers = with lib.maintainers; [ ashleyghooper drupol ];
-    platforms = lib.platforms.linux;
   };
 }
