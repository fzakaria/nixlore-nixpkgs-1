From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telescope: modernize
Date: Sun, 11 May 2025 06:30:26 +0000
Message-ID: <406082.patch.fd33196b5d5b@nixpkgs.nixlore.dev>
In-Reply-To: <406082@nixpkgs.nixlore.dev>
References: <406082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406082/commits/fd33196b5d5b2a1434e81d93bb0c9b3c80f220b4
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telescope/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/te/telescope/package.nix b/pkgs/by-name/te/telescope/package.nix
index 0bbbfcce9fe7..f412c0d7b28b 100644
--- a/pkgs/by-name/te/telescope/package.nix
+++ b/pkgs/by-name/te/telescope/package.nix
@@ -12,14 +12,14 @@
   buildPackages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "telescope";
   version = "0.11";
 
   src = fetchFromGitHub {
     owner = "omar-polo";
     repo = "telescope";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-GKeUXa4RKYkoywrCrpenfLt10Rdj9L0xYI3tf2hFAbk=";
   };
 
@@ -45,11 +45,11 @@ stdenv.mkDerivation rec {
     "HOSTCC=${buildPackages.stdenv.cc}/bin/${buildPackages.stdenv.cc.targetPrefix}cc"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Telescope is a w3m-like browser for Gemini";
-    homepage = "https://www.telescope-browser.org/";
-    license = licenses.isc;
-    maintainers = with maintainers; [ heph2 ];
-    platforms = platforms.unix;
+    homepage = "https://telescope-browser.org/";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [ heph2 ];
+    platforms = lib.platforms.unix;
   };
-}
+})
