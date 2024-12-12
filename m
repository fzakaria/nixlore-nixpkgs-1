From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xcb-imdkit: Enforce & fix under strictDeps
Date: Thu, 12 Dec 2024 20:30:11 +0000
Message-ID: <364712.patch.c21e9e74c7b8@nixpkgs.nixlore.dev>
In-Reply-To: <364712@nixpkgs.nixlore.dev>
References: <364712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364712/commits/c21e9e74c7b8014875a93d2e24bca669632d392a
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xc/xcb-imdkit/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xc/xcb-imdkit/package.nix b/pkgs/by-name/xc/xcb-imdkit/package.nix
index 7dbce20bd1e4..538b84c1c4bf 100644
--- a/pkgs/by-name/xc/xcb-imdkit/package.nix
+++ b/pkgs/by-name/xc/xcb-imdkit/package.nix
@@ -21,14 +21,16 @@ stdenv.mkDerivation rec {
     hash = "sha256-QfuetGPY6u4OhFiE5/CoVEpdODWnd1PHWBtM3ymsZ98=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
-    extra-cmake-modules
     xorgproto
     uthash
   ];
 
   buildInputs = [
+    extra-cmake-modules
     xcbutil
     xcbutilkeysyms
   ];
