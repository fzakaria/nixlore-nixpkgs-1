From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.orage: 4.18.0 -> 4.20.0
Date: Tue, 14 Jan 2025 12:31:18 +0000
Message-ID: <373723.patch.3b4a9255ab08@nixpkgs.nixlore.dev>
In-Reply-To: <373723@nixpkgs.nixlore.dev>
References: <373723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373723/commits/3b4a9255ab084de29e2a70881c4829b8f1c967ac
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/orage/-/compare/orage-4.18.0...orage-4.20.0
---
 pkgs/desktops/xfce/applications/orage/default.nix | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/desktops/xfce/applications/orage/default.nix b/pkgs/desktops/xfce/applications/orage/default.nix
index d5ca6ec37c4c..811150041a25 100644
--- a/pkgs/desktops/xfce/applications/orage/default.nix
+++ b/pkgs/desktops/xfce/applications/orage/default.nix
@@ -1,32 +1,34 @@
 {
   lib,
   mkXfceDerivation,
+  glib,
   gtk3,
   libical,
   libnotify,
   libxfce4ui,
-  popt,
+  libxfce4util,
   tzdata,
 }:
 
 mkXfceDerivation {
   category = "apps";
   pname = "orage";
-  version = "4.18.0";
+  version = "4.20.0";
 
-  sha256 = "sha256-vL9zexPbQKPqIzK5UqUIxkE9I7hEupkDOJehMgj2Leo=";
+  sha256 = "sha256-VaabhMRgH/q9HiFXBPQ90HbMLW21BXTvZtxd8bhYYnw=";
 
   buildInputs = [
+    glib
     gtk3
     libical
     libnotify
     libxfce4ui
-    popt
+    libxfce4util
   ];
 
   postPatch = ''
-    substituteInPlace src/parameters.c        --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
-    substituteInPlace src/tz_zoneinfo_read.c  --replace "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+    substituteInPlace src/parameters.c        --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
+    substituteInPlace src/tz_zoneinfo_read.c  --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"
   '';
 
   meta = with lib; {
