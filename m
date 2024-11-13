From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autoraise: fix darwin
Date: Wed, 13 Nov 2024 01:13:28 +0000
Message-ID: <355568.patch.9ce28cbd7ed6@nixpkgs.nixlore.dev>
In-Reply-To: <355568@nixpkgs.nixlore.dev>
References: <355568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355568/commits/9ce28cbd7ed6bffa6df8c783c91453d575a0797a
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Private frameworks need to be injected through a new hook. This requires
configuration for the hook to be activated.
---
 pkgs/by-name/au/autoraise/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/au/autoraise/package.nix b/pkgs/by-name/au/autoraise/package.nix
index 4a1b0623cb3b..9f0f1a19aa86 100644
--- a/pkgs/by-name/au/autoraise/package.nix
+++ b/pkgs/by-name/au/autoraise/package.nix
@@ -2,9 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  darwin,
+  apple-sdk,
 }:
-
 stdenv.mkDerivation rec {
   pname = "autoraise";
   version = "5.3";
@@ -16,13 +15,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-OsvmNHpQ46+cWkR4Nz/9oIgSFSWLfCwZnAnRKRiNm5E=";
   };
 
-  buildInputs = with darwin.apple_sdk.frameworks; [
-    AppKit
-    SkyLight
+  buildInputs = [
+    apple-sdk.privateFrameworksHook
   ];
 
-  dontConfigure = true;
-
   buildPhase = ''
     runHook preBuild
     $CXX -std=c++03 -fobjc-arc -D"NS_FORMAT_ARGUMENT(A)=" -D"SKYLIGHT_AVAILABLE=1" -o AutoRaise AutoRaise.mm -framework AppKit -framework SkyLight
