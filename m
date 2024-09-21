From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] saga: fix crash when displaying file picker
Date: Sat, 21 Sep 2024 13:48:40 +0000
Message-ID: <343504.patch.908190b81f2d@nixpkgs.nixlore.dev>
In-Reply-To: <343504@nixpkgs.nixlore.dev>
References: <343504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343504/commits/908190b81f2d438ad9857bbcc5533cc3d1243c7b
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 57f0665527dc..ee6806db3b57 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -6,6 +6,7 @@
   cmake,
   desktopToDarwinBundle,
   pkg-config,
+  wrapGAppsHook3,
   # not native
   gdal,
   wxGTK32,
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     cmake
+    wrapGAppsHook3
     pkg-config
   ] ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
