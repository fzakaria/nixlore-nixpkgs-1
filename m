From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deepin.deepin-editor: 6.5.8 -> 6.5.15
Date: Tue, 25 Feb 2025 07:33:38 +0000
Message-ID: <384954.patch.f959a7039f58@nixpkgs.nixlore.dev>
In-Reply-To: <384954@nixpkgs.nixlore.dev>
References: <384954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384954/commits/f959a7039f58b106e3957d86ebf34d6d90ffeb73
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/linuxdeepin/deepin-editor/compare/6.5.8...6.5.15
---
 pkgs/desktops/deepin/apps/deepin-editor/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/deepin/apps/deepin-editor/default.nix b/pkgs/desktops/deepin/apps/deepin-editor/default.nix
index 28ec4b9600e2..b0b6deea9f9f 100644
--- a/pkgs/desktops/deepin/apps/deepin-editor/default.nix
+++ b/pkgs/desktops/deepin/apps/deepin-editor/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "deepin-editor";
-  version = "6.5.8";
+  version = "6.5.15";
 
   src = fetchFromGitHub {
     owner = "linuxdeepin";
     repo = pname;
     rev = version;
-    hash = "sha256-QMq7DIggMhY4EseIa7/tvgxGwZn07OitOm1YjrzMFHg=";
+    hash = "sha256-aMxEESZ/noGtEDpQZz1asR0M+wnAfQT1FXLaQB6B0Zs=";
   };
 
   nativeBuildInputs = [
@@ -50,6 +50,9 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [ "-DVERSION=${version}" ];
 
+  # Fix build with icu4c: "error: parameter declared 'auto'"
+  env.NIX_CFLAGS_COMPILE = toString [ "--std=c++17" ];
+
   meta = {
     description = "Desktop text editor that supports common text editing features";
     homepage = "https://github.com/linuxdeepin/deepin-editor";
