From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] darwin.top: remove code for macOS < 11
Date: Tue, 29 Oct 2024 15:26:07 +0000
Message-ID: <352129.patch.082b0535df73@nixpkgs.nixlore.dev>
In-Reply-To: <352129@nixpkgs.nixlore.dev>
References: <352129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352129/commits/082b0535df73f898344701a09010ee232c717e2c
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/darwin/apple-source-releases/top/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/top/package.nix b/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
index f08b9efce1a2..35737d5f748b 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/top/package.nix
@@ -1,5 +1,5 @@
 {
-  apple-sdk_11,
+  apple-sdk,
   fetchpatch2,
   libutil,
   mkAppleDerivation,
@@ -8,7 +8,7 @@
 }:
 
 let
-  xnu = apple-sdk_11.sourceRelease "xnu";
+  xnu = apple-sdk.sourceRelease "xnu";
 in
 mkAppleDerivation {
   releaseName = "top";
@@ -33,7 +33,6 @@ mkAppleDerivation {
   '';
 
   buildInputs = [
-    apple-sdk_11
     libutil
     ncurses
   ];
