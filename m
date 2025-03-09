From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vipsdisp: 2.6.3 -> 3.1.0
Date: Sun, 09 Mar 2025 21:58:07 +0000
Message-ID: <388543.patch.f7572bb58ea7@nixpkgs.nixlore.dev>
In-Reply-To: <388543@nixpkgs.nixlore.dev>
References: <388543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388543/commits/f7572bb58ea72c9cc0f9f8805ccb8a40c57f6989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vipsdisp/package.nix | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/vi/vipsdisp/package.nix b/pkgs/by-name/vi/vipsdisp/package.nix
index 80dcef083886..f7cd36737c27 100644
--- a/pkgs/by-name/vi/vipsdisp/package.nix
+++ b/pkgs/by-name/vi/vipsdisp/package.nix
@@ -14,23 +14,15 @@
 
 stdenv.mkDerivation rec {
   pname = "vipsdisp";
-  version = "2.6.3";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "jcupitt";
     repo = "vipsdisp";
-    rev = "v${version}";
-    hash = "sha256-a8wqDTVZnhqk0zHAuGvwjtJTM0irN2tkRIjx6sIteV0=";
+    tag = "v${version}";
+    hash = "sha256-3HciPvem8ySIW/H7d5M71lQV9mBcT6ZlpF3yo8BXsPE=";
   };
 
-  patches = [
-    # Fixes build with clang
-    (fetchpatch2 {
-      url = "https://github.com/jcupitt/vipsdisp/commit/e95888153838d6e58d5b9fd7c08e3d03db38e8b1.patch?full_index=1";
-      hash = "sha256-MtQ9AMvl2MkHSLyOuwFVbmNiCEoPPnrK3EoUdvqEtOo=";
-    })
-  ];
-
   postPatch = ''
     chmod +x ./meson_post_install.py
     patchShebangs ./meson_post_install.py
@@ -52,12 +44,12 @@ stdenv.mkDerivation rec {
   # No tests implemented.
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/jcupitt/vipsdisp";
     description = "Tiny image viewer with libvips";
-    license = licenses.mit;
+    license = lib.licenses.mit;
     mainProgram = "vipsdisp";
-    maintainers = with maintainers; [ foo-dogsquared ];
-    platforms = platforms.unix;
+    maintainers = with lib.maintainers; [ foo-dogsquared ];
+    platforms = lib.platforms.unix;
   };
 }
