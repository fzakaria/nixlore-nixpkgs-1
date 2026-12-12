From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] libpagemaker: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 12:20:29 +0000
Message-ID: <601308.patch.b421415f1c67@nixpkgs.nixlore.dev>
In-Reply-To: <601308@nixpkgs.nixlore.dev>
References: <601308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601308/commits/b421415f1c67cc754c2f1ff38af457711225067c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpagemaker/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpagemaker/package.nix b/pkgs/by-name/li/libpagemaker/package.nix
index e3956f37868d..6bc26d64eb99 100644
--- a/pkgs/by-name/li/libpagemaker/package.nix
+++ b/pkgs/by-name/li/libpagemaker/package.nix
@@ -17,11 +17,16 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-fAtCNbP0fI2LxTOPPh5zbdF50wWhsrfSoNFPVU9tBas=";
   };
 
-  nativeBuildInputs = [ pkg-config ];
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    doxygen
+    pkg-config
+  ];
 
   buildInputs = [
     boost
-    doxygen
     librevenge
   ];
 
