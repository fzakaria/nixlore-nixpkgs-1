From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] icbm3d: fix build on gcc-14
Date: Sat, 22 Feb 2025 12:46:31 +0000
Message-ID: <384230.patch.80ba9a7458ec@nixpkgs.nixlore.dev>
In-Reply-To: <384230@nixpkgs.nixlore.dev>
References: <384230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384230/commits/80ba9a7458ec3a4830ea22c447607255d760ec53
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icbm3d/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ic/icbm3d/package.nix b/pkgs/by-name/ic/icbm3d/package.nix
index 27c398dc641c..ecefe095c3c6 100644
--- a/pkgs/by-name/ic/icbm3d/package.nix
+++ b/pkgs/by-name/ic/icbm3d/package.nix
@@ -15,6 +15,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ libX11 ];
 
+  # Function are declared after they are used in the file, this is error since gcc-14.
+  #   randnum.c:25:3: warning: implicit declaration of function 'srand' [-Wimplicit-function-declaration]
+  #   randnum.c:33:7: warning: implicit declaration of function 'rand'; did you mean 'randnum'? [-Wimplicit-function-declaration]
+  #   text.c:34:50: warning: implicit declaration of function 'strlen' [-Wimplicit-function-declaration]
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+
   installPhase = ''
     mkdir -p $out/bin
     cp icbm3d $out/bin
