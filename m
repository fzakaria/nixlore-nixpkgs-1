From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] yoda: workaround darwin detection
Date: Tue, 18 Feb 2025 08:50:57 +0000
Message-ID: <383055.patch.07679a005a55@nixpkgs.nixlore.dev>
In-Reply-To: <383055@nixpkgs.nixlore.dev>
References: <383055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383055/commits/07679a005a55bb33bf62556c60e9ed18fab4030d
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoda/package.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/yo/yoda/package.nix b/pkgs/by-name/yo/yoda/package.nix
index 838eb0733065..1f98ae4f135a 100644
--- a/pkgs/by-name/yo/yoda/package.nix
+++ b/pkgs/by-name/yo/yoda/package.nix
@@ -30,20 +30,16 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs =
-    [
-      python3
-    ]
+    [ python3 ]
     ++ (with python3.pkgs; [
       numpy
       matplotlib
     ])
-    ++ lib.optionals withRootSupport [
-      root
-    ];
+    ++ lib.optionals withRootSupport [ root ];
 
-  propagatedBuildInputs = [
-    zlib
-  ];
+  propagatedBuildInputs = [ zlib ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-DWITH_OSX";
 
   strictDeps = true;
 
