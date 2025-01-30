From: "nayeko" <nayeko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2rayn: remove Exec absolute path
Date: Thu, 30 Jan 2025 15:25:38 +0000
Message-ID: <378019.patch.7086c7cc6cb0@nixpkgs.nixlore.dev>
In-Reply-To: <378019@nixpkgs.nixlore.dev>
References: <378019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378019/commits/7086c7cc6cb01fdf3fca0d239d5281bf86f73cb9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2rayn/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/v2/v2rayn/package.nix b/pkgs/by-name/v2/v2rayn/package.nix
index 6fc6929ec6ad..5838780ad20e 100644
--- a/pkgs/by-name/v2/v2rayn/package.nix
+++ b/pkgs/by-name/v2/v2rayn/package.nix
@@ -17,6 +17,7 @@
   xorg,
   xdg-utils,
 }:
+
 buildDotnetModule rec {
   pname = "v2rayn";
   version = "7.7.1";
@@ -36,7 +37,7 @@ buildDotnetModule rec {
     substituteInPlace v2rayN/ServiceLib/Common/Utils.cs \
       --replace-fail "/bin/bash" "${bash}/bin/bash"
     substituteInPlace v2rayN/ServiceLib/Handler/AutoStartupHandler.cs \
-      --replace-fail "Utils.GetExePath())" '"${placeholder "out"}/bin/v2rayN")'
+      --replace-fail "Utils.GetExePath())" '"v2rayN")'
     substituteInPlace v2rayN/ServiceLib/ViewModels/MainWindowViewModel.cs \
       --replace-fail "nautilus" "${xdg-utils}/bin/xdg-open"
   '';
@@ -64,14 +65,14 @@ buildDotnetModule rec {
     (lib.getLib stdenv.cc.cc)
   ];
 
-  runtimeDeps = [
-    xorg.libX11
-    xorg.libXrandr
-    xorg.libXi
-    xorg.libICE
-    xorg.libSM
-    xorg.libXcursor
-    xorg.libXext
+  runtimeDeps = with xorg; [
+    libX11
+    libXrandr
+    libXi
+    libICE
+    libSM
+    libXcursor
+    libXext
   ];
 
   desktopItems = [
