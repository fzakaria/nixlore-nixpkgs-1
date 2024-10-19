From: "Zhenbo Li" <lizhenbo@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Fix code format
Date: Sat, 19 Oct 2024 18:10:52 +0000
Message-ID: <349832.patch.e5cf45e18d6d@nixpkgs.nixlore.dev>
In-Reply-To: <349832@nixpkgs.nixlore.dev>
References: <349832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349832/commits/e5cf45e18d6d573df13a227ce99631da749f8f2d
X-GitHub-Login: Endle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdfarranger/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/pd/pdfarranger/package.nix b/pkgs/by-name/pd/pdfarranger/package.nix
index 0fc664102619..188e55bf09b1 100644
--- a/pkgs/by-name/pd/pdfarranger/package.nix
+++ b/pkgs/by-name/pd/pdfarranger/package.nix
@@ -21,15 +21,18 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-94qziqJaKW8/L/6+U1yojxdG8BmeAStn+qbfGemTrVA=";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook3 ]
-  ++ lib.optionals pkgs.stdenv.isDarwin [
-    pkgs.gettext
-  ];
+  nativeBuildInputs =
+    [ wrapGAppsHook3 ]
+    ++ lib.optionals pkgs.stdenv.isDarwin [
+      pkgs.gettext
+    ];
 
-  patchPhase = '' '' + lib.optionals pkgs.stdenv.isDarwin  ''
-    LINTL="${lib.getLib pkgs.gettext}/lib/libintl.8.dylib"
-    sed -i "s@return 'libintl.8.dylib'@return '$LINTL'@" pdfarranger/pdfarranger.py
-  '';
+  patchPhase =
+    ''''
+    + lib.optionals pkgs.stdenv.isDarwin ''
+      LINTL="${lib.getLib pkgs.gettext}/lib/libintl.8.dylib"
+      sed -i "s@return 'libintl.8.dylib'@return '$LINTL'@" pdfarranger/pdfarranger.py
+    '';
 
   build-system = with python3Packages; [ setuptools ];
 
