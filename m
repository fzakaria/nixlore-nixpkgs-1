From: "ScienceMarc" <24737495+ScienceMarc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gridtracker: 1.24.0922 -> 2.250421.1
Date: Thu, 01 May 2025 21:44:29 +0000
Message-ID: <403463.patch.e5e89f308d29@nixpkgs.nixlore.dev>
In-Reply-To: <403463@nixpkgs.nixlore.dev>
References: <403463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403463/commits/e5e89f308d29c94a7f1ea64de4105e6c1d9d1a2e
X-GitHub-Login: ScienceMarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridtracker/package.nix | 44 +++++++------------------
 1 file changed, 11 insertions(+), 33 deletions(-)

diff --git a/pkgs/by-name/gr/gridtracker/package.nix b/pkgs/by-name/gr/gridtracker/package.nix
index 16788295631c..deb6f7d82513 100644
--- a/pkgs/by-name/gr/gridtracker/package.nix
+++ b/pkgs/by-name/gr/gridtracker/package.nix
@@ -1,42 +1,17 @@
 {
   lib,
-  stdenv,
-  fetchFromGitLab,
-  nix-update-script,
-  nwjs,
-  wrapGAppsHook3,
+  appimageTools,
+  fetchurl,
 }:
 
-stdenv.mkDerivation rec {
+appimageTools.wrapType2 rec {
   pname = "gridtracker";
-  version = "1.24.0922";
-
-  src = fetchFromGitLab {
-    owner = "gridtracker.org";
-    repo = "gridtracker";
-    rev = "v${version}";
-    hash = "sha256-6WgP13JVOzYnYtCDH3qCQXT70X9j4yqlUb18FFf1aSY=";
+  version = "2.250421.1";
+  src = fetchurl {
+    url = "https://download2.gridtracker.org/GridTracker2-${version}-x86_64.AppImage";
+    sha256 = "sha256-nb/V50Ds+UojTEHTWeYLg2iI8quU15lcsgtEKdkiTpw=";
   };
 
-  nativeBuildInputs = [ wrapGAppsHook3 ];
-
-  postPatch = ''
-    substituteInPlace Makefile \
-      --replace '$(DESTDIR)/usr' '$(DESTDIR)/'
-    substituteInPlace gridtracker.sh \
-      --replace "exec nw" "exec ${nwjs}/bin/nw" \
-      --replace "/usr/share/gridtracker" "$out/share/gridtracker"
-    substituteInPlace gridtracker.desktop \
-      --replace "/usr/share/gridtracker/gridview.png" "$out/share/gridtracker/gridview.png"
-  '';
-
-  makeFlags = [
-    "DESTDIR=$(out)"
-    "NO_DIST_INSTALL=1"
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
   meta = with lib; {
     description = "Amateur radio companion to WSJT-X or JTDX";
     mainProgram = "gridtracker";
@@ -49,6 +24,9 @@ stdenv.mkDerivation rec {
     homepage = "https://gridtracker.org";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ melling ];
+    maintainers = with maintainers; [
+      melling
+      sciencemarc
+    ];
   };
 }
