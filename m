From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lomiri.biometryd: pin Boost 1.86 for now
Date: Fri, 17 Jan 2025 07:43:43 +0000
Message-ID: <374477.patch.10e44feab32b@nixpkgs.nixlore.dev>
In-Reply-To: <374477@nixpkgs.nixlore.dev>
References: <374477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374477/commits/10e44feab32bb82cb688144a57c0d8f64335d16f
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/lomiri/services/biometryd/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lomiri/services/biometryd/default.nix b/pkgs/desktops/lomiri/services/biometryd/default.nix
index fba0305124b9..3c590f7d2bf5 100644
--- a/pkgs/desktops/lomiri/services/biometryd/default.nix
+++ b/pkgs/desktops/lomiri/services/biometryd/default.nix
@@ -4,7 +4,8 @@
   fetchFromGitLab,
   gitUpdater,
   testers,
-  boost,
+  # Pin Boost 1.86 due to use of boost::asio::io_service.
+  boost186,
   cmake,
   cmake-extras,
   dbus,
@@ -65,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost
+    boost186
     cmake-extras
     dbus
     dbus-cpp
