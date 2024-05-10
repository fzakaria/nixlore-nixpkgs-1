From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] flutter: better cross compiling
Date: Fri, 10 May 2024 16:19:50 +0000
Message-ID: <310630.patch.55443293b10c@nixpkgs.nixlore.dev>
In-Reply-To: <310630@nixpkgs.nixlore.dev>
References: <310630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310630/commits/55443293b10ce3648c1826ebffac649ce25b0b78
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/flutter.nix | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index 1c54d9c0475a..0b66dd470b2d 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -9,10 +9,7 @@
 , stdenv
 , callPackage
 , makeWrapper
-, darwin
-, git
-, which
-, jq
+, buildPackages
 , flutterTools ? callPackage ./flutter-tools.nix {
     inherit dart version;
     flutterSrc = src;
@@ -28,9 +25,8 @@ let
       name = "flutter-${version}-unwrapped";
       inherit src patches version;
 
-      buildInputs = [ git ];
-      nativeBuildInputs = [ makeWrapper jq ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
+      nativeBuildInputs = with buildPackages; ([ makeWrapper jq git ]
+        ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]);
 
       preConfigure = ''
         if [ "$(< bin/internal/engine.version)" != '${engineVersion}' ]; then
@@ -110,8 +106,8 @@ let
       '';
 
       doInstallCheck = true;
-      nativeInstallCheckInputs = [ which ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.DarwinTools ];
+      nativeInstallCheckInputs = with buildPackages; ([ which ]
+        ++ lib.optionals stdenv.buildPlatform.isDarwin [ darwin.DarwinTools ]);
       installCheckPhase = ''
         runHook preInstallCheck
 
