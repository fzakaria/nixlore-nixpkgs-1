From: "D3vil0p3r" <vozaanthony@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ext3grep: add darwin support
Date: Sun, 18 Feb 2024 16:56:08 +0000
Message-ID: <289781.patch.526f1e5c47cb@nixpkgs.nixlore.dev>
In-Reply-To: <289781@nixpkgs.nixlore.dev>
References: <289781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289781/commits/526f1e5c47cba3fd1b028ae258c8c4c1f5fa46e2
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/ext3grep/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
index 9e5ab4daf37f..f3f063792e91 100644
--- a/pkgs/by-name/ex/ext3grep/package.nix
+++ b/pkgs/by-name/ex/ext3grep/package.nix
@@ -39,12 +39,16 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  makeFlags = [
+    "CXX=c++"
+  ];
+
   meta = with lib; {
     description = "A tool to investigate an ext3 file system for deleted content and possibly recover it";
     mainProgram = "ext3grep";
     homepage = "https://code.google.com/archive/p/ext3grep/";
     maintainers = with maintainers; [ d3vil0p3r ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     license = licenses.gpl2Plus;
   };
 })
