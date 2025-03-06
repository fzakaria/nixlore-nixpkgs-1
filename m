From: "Phyzait Lu" <i@phyzait.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] refine out tree
Date: Thu, 06 Mar 2025 13:59:30 +0000
Message-ID: <387603.patch.5c0cea5fb261@nixpkgs.nixlore.dev>
In-Reply-To: <387603@nixpkgs.nixlore.dev>
References: <387603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387603/commits/5c0cea5fb261ffbe2c37486954f6ee69a0229ea4
X-GitHub-Login: hilaolu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minbrowser/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/minbrowser/package.nix b/pkgs/by-name/mi/minbrowser/package.nix
index e0636ddbcb12..b6cf67cec609 100644
--- a/pkgs/by-name/mi/minbrowser/package.nix
+++ b/pkgs/by-name/mi/minbrowser/package.nix
@@ -59,7 +59,12 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.cc.lib # libgcc_s.so
   ];
 
-  unpackPhase = "dpkg-deb -x $src $out";
+  unpackPhase = "
+    dpkg-deb -x $src $out
+    mv $out/usr/share $out
+    mkdir -p $out/bin
+    ln -s $out/opt/Min/min $out/bin/min
+  ";
 
   passthru.updateScript = nix-update-script { };
 
