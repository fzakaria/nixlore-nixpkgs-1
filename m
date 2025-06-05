From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] mediastreamer-openh264: linphone-4.4.1 -> linphone-5.2.6
Date: Thu, 05 Jun 2025 22:40:15 +0000
Message-ID: <414360.patch.88d6609c7b9c@nixpkgs.nixlore.dev>
In-Reply-To: <414360@nixpkgs.nixlore.dev>
References: <414360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414360/commits/88d6609c7b9cb326b79b72b320f9da6d07217b03
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../development/libraries/mediastreamer/msopenh264.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/mediastreamer/msopenh264.nix b/pkgs/development/libraries/mediastreamer/msopenh264.nix
index 67b063ec2129..8bba465d3180 100644
--- a/pkgs/development/libraries/mediastreamer/msopenh264.nix
+++ b/pkgs/development/libraries/mediastreamer/msopenh264.nix
@@ -9,15 +9,15 @@
 
 stdenv.mkDerivation rec {
   pname = "msopenh264";
-  version = "linphone-4.4.1";
+  version = "linphone-5.2.6";
 
   src = fetchFromGitLab {
     domain = "gitlab.linphone.org";
     owner = "public";
     group = "BC";
     repo = pname;
-    rev = "5603a432be2ed10f5d5a5ce068ef83ab2a996d6b";
-    sha256 = "sha256-AqZ7tsNZw2Djgyo1JBJbT/c3eQVyEn6r3CT6DQLD/B8=";
+    rev = "041b07a81f88f1dde2ebb7a1ea0b0e2ec281ab20";
+    sha256 = "sha256-IRdHDlcmiZp/FhuAg7pnY/pnuVaZzGB20zMO1kpHjkM=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   # Do not build static libraries
   cmakeFlags = [
-    "-DENABLE_STATIC=NO"
+    "-DBUILD_SHARED_LIBS=ON"
     "-DCMAKE_SKIP_INSTALL_RPATH=ON"
   ];
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   # https://gitlab.linphone.org/BC/public/msopenh264/issues/1
   installPhase = ''
     mkdir -p $out/lib/mediastreamer/plugins
-    cp src/libmsopenh264.so $out/lib/mediastreamer/plugins/
+    cp lib/mediastreamer2/plugins/libmsopenh264.so $out/lib/mediastreamer/plugins/
   '';
 
   meta = with lib; {
