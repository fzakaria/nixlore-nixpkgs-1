From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maliit-framework: fix build
Date: Fri, 10 Jan 2025 09:34:47 +0000
Message-ID: <372607.patch.736b92c465c0@nixpkgs.nixlore.dev>
In-Reply-To: <372607@nixpkgs.nixlore.dev>
References: <372607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372607/commits/736b92c465c099d5dd926f8441ade713b266b506
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/maliit-framework/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/maliit-framework/default.nix b/pkgs/applications/misc/maliit-framework/default.nix
index 87d388e02d29..8d14bf2bdf0e 100644
--- a/pkgs/applications/misc/maliit-framework/default.nix
+++ b/pkgs/applications/misc/maliit-framework/default.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   fetchpatch,
 
+  qtbase,
+
   at-spi2-atk,
   at-spi2-core,
   libepoxy,
@@ -68,7 +70,7 @@ mkDerivation rec {
   ];
 
   cmakeFlags = [
-    "-DQT5_PLUGINS_INSTALL_DIR=${placeholder "out"}/$qtPluginPrefix"
+    "-DQT5_PLUGINS_INSTALL_DIR=${placeholder "out"}/${qtbase.qtPluginPrefix}"
   ];
 
   meta = with lib; {
