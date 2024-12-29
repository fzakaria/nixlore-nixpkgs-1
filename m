From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ryzenadj: fix and enable strictDeps
Date: Sun, 29 Dec 2024 14:20:16 +0000
Message-ID: <369138.patch.cc4b85e6d3b2@nixpkgs.nixlore.dev>
In-Reply-To: <369138@nixpkgs.nixlore.dev>
References: <369138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369138/commits/cc4b85e6d3b24b7fcf00183d174b4bfde772eeef
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ry/ryzenadj/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ry/ryzenadj/package.nix b/pkgs/by-name/ry/ryzenadj/package.nix
index 91e790b7c9cd..3f6a9206a24a 100644
--- a/pkgs/by-name/ry/ryzenadj/package.nix
+++ b/pkgs/by-name/ry/ryzenadj/package.nix
@@ -17,10 +17,15 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    pciutils
     cmake
   ];
 
+  buildInputs = [
+    pciutils
+  ];
+
+  strictDeps = true;
+
   installPhase = ''
     install -D libryzenadj.so $out/lib/libryzenadj.so
     install -D ryzenadj $out/bin/ryzenadj
