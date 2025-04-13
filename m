From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] steamtinkerlaunch: add updateScript
Date: Sun, 13 Apr 2025 00:33:30 +0000
Message-ID: <398244.patch.f7995229a9aa@nixpkgs.nixlore.dev>
In-Reply-To: <398244@nixpkgs.nixlore.dev>
References: <398244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398244/commits/f7995229a9aa6ca7a5d01771599752c06b55555e
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steamtinkerlaunch/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steamtinkerlaunch/package.nix b/pkgs/by-name/st/steamtinkerlaunch/package.nix
index 15df2b9c7bea..7f3fdbc3b933 100644
--- a/pkgs/by-name/st/steamtinkerlaunch/package.nix
+++ b/pkgs/by-name/st/steamtinkerlaunch/package.nix
@@ -7,14 +7,15 @@
   procps,
   stdenvNoCC,
   unixtools,
+  unstableGitUpdater,
   unzip,
   usbutils,
+  util-linux,
   wget,
+  writeShellApplication,
   xdotool,
   xorg,
   yad,
-  util-linux,
-  writeShellApplication,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -28,6 +29,10 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-CGtSGAm+52t2zFsPJEsm76w+FEHhbOd9NYuerGa31tc=";
   };
 
+  passthru.updateScript = unstableGitUpdater {
+    tagPrefix = "v";
+  };
+
   outputs = [
     "out"
     "steamcompattool"
