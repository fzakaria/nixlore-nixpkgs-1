From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guile-disarchive: set strictDeps
Date: Sat, 14 Oct 2023 22:01:48 +0000
Message-ID: <261119.patch.3d246b92d8ec@nixpkgs.nixlore.dev>
In-Reply-To: <261119@nixpkgs.nixlore.dev>
References: <261119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261119/commits/3d246b92d8ec04778c567fe03b7270eb66a892da
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-disarchive/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/gu/guile-disarchive/package.nix b/pkgs/by-name/gu/guile-disarchive/package.nix
index c4b56ce62212..a81157db614e 100644
--- a/pkgs/by-name/gu/guile-disarchive/package.nix
+++ b/pkgs/by-name/gu/guile-disarchive/package.nix
@@ -19,9 +19,15 @@ stdenv.mkDerivation rec {
     hash = "sha256-Agt7v5HTpaskXuYmMdGDRIolaqCHUpwd/CfbZCe9Ups=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     autoreconfHook
+    guile
     pkg-config
+  ];
+
+  buildInputs = [
     guile
     zlib
   ];
