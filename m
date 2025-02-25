From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flashprog: 1.3 -> 1.4
Date: Tue, 25 Feb 2025 15:36:36 +0000
Message-ID: <385048.patch.341bff09a01c@nixpkgs.nixlore.dev>
In-Reply-To: <385048@nixpkgs.nixlore.dev>
References: <385048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385048/commits/341bff09a01c23930dd6b187e6ce0be56f8246a0
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/by-name/fl/flashprog/package.nix | 15 +++------------
 1 file changed, 3 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/fl/flashprog/package.nix b/pkgs/by-name/fl/flashprog/package.nix
index 67c5805073a2..df6d0cf042c1 100644
--- a/pkgs/by-name/fl/flashprog/package.nix
+++ b/pkgs/by-name/fl/flashprog/package.nix
@@ -17,23 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flashprog";
-  version = "1.3";
+  version = "1.4";
 
   src = fetchgit {
     url = "https://review.sourcearcade.org/flashprog";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-S+UKDtpKYenwm+zR+Bg8HHxb2Jr7mFHAVCZdZTqCyRQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mpSmPZ306DedRi3Dcck/cDqoumgwFYpljiJtma+LZz4=";
   };
 
-  patches = [
-    # fixes compiler warnings on Darwin
-    (fetchpatch {
-      url = "https://review.sourcearcade.org/changes/flashprog~309/revisions/2/patch?download";
-      hash = "sha256-eiEenR8+CHCJcNx9YY09I7gxRGUQWmaQlmXtykvXyMU=";
-      decode = "base64 -d";
-    })
-  ];
-
   nativeBuildInputs = [
     meson
     ninja
