From: "Bryan Lai" <bryanlais@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] newt, python3Packages.snack: fix darwin linking
Date: Fri, 28 Feb 2025 04:14:36 +0000
Message-ID: <385725.patch.80860b906af6@nixpkgs.nixlore.dev>
In-Reply-To: <385725@nixpkgs.nixlore.dev>
References: <385725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385725/commits/80860b906af62d7b9b12ba29b0e4f337ddf200be
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/newt/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ne/newt/package.nix b/pkgs/by-name/ne/newt/package.nix
index b62cdf502b07..d70c31e27f8c 100644
--- a/pkgs/by-name/ne/newt/package.nix
+++ b/pkgs/by-name/ne/newt/package.nix
@@ -43,7 +43,9 @@ stdenv.mkDerivation rec {
       gettext # for darwin with clang
     ];
 
-  NIX_LDFLAGS = "-lncurses";
+  NIX_LDFLAGS =
+    "-lncurses"
+    + lib.optionalString stdenv.hostPlatform.isDarwin " -L${python3}/lib -lpython${python3.pythonVersion}";
 
   preConfigure = ''
     # If CPP is set explicitly, configure and make will not agree about which
