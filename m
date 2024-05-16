From: =?utf-8?q?Cl=C3=A9ment?= <clement2104.boillot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/17] csfml: 2.5.2 -> 2.6.0
Date: Thu, 16 May 2024 09:02:52 +0000
Message-ID: <312161.patch.4185a7e22a1f@nixpkgs.nixlore.dev>
In-Reply-To: <312161@nixpkgs.nixlore.dev>
References: <312161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312161/commits/4185a7e22a1fe407d5768e1340a36e18d33857c2
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/csfml/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
index 397d5186a1c4..6c9d19d99803 100644
--- a/pkgs/development/libraries/csfml/default.nix
+++ b/pkgs/development/libraries/csfml/default.nix
@@ -2,16 +2,19 @@
 
 stdenv.mkDerivation rec {
   pname = "csfml";
-  version = "2.5.2";
+  version = "2.6.0";
   src = fetchFromGitHub {
     owner = "SFML";
     repo  = "CSFML";
     rev   = version;
-    sha256 = "sha256-A5C/4SnxUX7mW1wkPWJWX3dwMhrJ79DkBuZ7UYzTOqE=";
+    hash = "sha256-wwDHuyh4zMi0XCjIK7dUWiscPA+r8zLEvomuul6nlyQ=";
   };
   nativeBuildInputs = [ cmake ];
   buildInputs = [ sfml ];
-  cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/" ];
+  cmakeFlags = [
+    "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/"
+    "-DCSFML_PKGCONFIG_INSTALL_PREFIX=share/pkgconfig"
+  ];
 
   meta = with lib; {
     homepage = "https://www.sfml-dev.org/";
