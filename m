From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] recoverjpeg: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:14:45 +0000
Message-ID: <600997.patch.86b1cf116288@nixpkgs.nixlore.dev>
In-Reply-To: <600997@nixpkgs.nixlore.dev>
References: <600997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600997/commits/86b1cf116288cc5f74a11ae5257fed5736a039b5
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recoverjpeg/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/re/recoverjpeg/package.nix b/pkgs/by-name/re/recoverjpeg/package.nix
index cf2c3e04c95e..d9ab9e924696 100644
--- a/pkgs/by-name/re/recoverjpeg/package.nix
+++ b/pkgs/by-name/re/recoverjpeg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   makeWrapper,
   python3,
   exif,
@@ -17,9 +18,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "009jgxi8lvdp00dwfj0n4x5yqrf64x00xdkpxpwgl2v8wcqn56fv";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ makeWrapper ];
 
-  buildInputs = [ python3 ];
+  buildInputs = [
+    bashNonInteractive # Shebang of sort-pictures
+    python3
+  ];
 
   postFixup = ''
     wrapProgram $out/bin/sort-pictures \
