From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lanzaboote-tool: 0.3.0 -> 0.4.1
Date: Thu, 26 Dec 2024 03:36:41 +0000
Message-ID: <368246.patch.193179855be7@nixpkgs.nixlore.dev>
In-Reply-To: <368246@nixpkgs.nixlore.dev>
References: <368246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368246/commits/193179855be72e53e844adf44a60c2a5be8b0a79
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/by-name/la/lanzaboote-tool/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lanzaboote-tool/package.nix b/pkgs/by-name/la/lanzaboote-tool/package.nix
index 9751bf580a50..bc783cc504c7 100644
--- a/pkgs/by-name/la/lanzaboote-tool/package.nix
+++ b/pkgs/by-name/la/lanzaboote-tool/package.nix
@@ -11,17 +11,17 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "lanzaboote-tool";
-  version = "0.3.0";
+  version = "0.4.1";
 
   src = fetchFromGitHub {
     owner = "nix-community";
     repo = "lanzaboote";
     tag = "v${version}";
-    hash = "sha256-Fb5TeRTdvUlo/5Yi2d+FC8a6KoRLk2h1VE0/peMhWPs=";
+    hash = "sha256-eSZyrQ9uoPB9iPQ8Y5H7gAmAgAvCw3InStmU3oEjqsE=";
   };
 
   sourceRoot = "source/rust/tool";
-  cargoHash = "sha256-g4WzqfH6DZVUuNb0jV3MFdm3h7zy2bQ6d3agrXesWgc=";
+  cargoHash = "sha256-veUpirIxUhTanUWhZgK1grgqsjYDBpgAUp21nNiZjMs=";
 
   env.TEST_SYSTEMD = systemd;
   doCheck = lib.meta.availableOn stdenv.hostPlatform systemd;
@@ -31,6 +31,9 @@ rustPlatform.buildRustPackage rec {
   ];
 
   postInstall = ''
+    if [[ -f $out/bin/lzbt-systemd ]]; then
+      mv $out/bin/lzbt{-systemd,}
+    fi
     # Clean PATH to only contain what we need to do objcopy.
     # This is still an unwrapped lanzaboote tool lacking of the
     # UEFI stub location.
