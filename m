From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] miracle-wm: 0.2.1 -> 0.3.0
Date: Mon, 10 Jun 2024 14:24:30 +0000
Message-ID: <318815.patch.c8b213a29731@nixpkgs.nixlore.dev>
In-Reply-To: <318815@nixpkgs.nixlore.dev>
References: <318815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318815/commits/c8b213a297314454db73054a50b444efdd82ad55
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miracle-wm/package.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/miracle-wm/package.nix b/pkgs/by-name/mi/miracle-wm/package.nix
index 3b8f9964db31..e29deb34f943 100644
--- a/pkgs/by-name/mi/miracle-wm/package.nix
+++ b/pkgs/by-name/mi/miracle-wm/package.nix
@@ -4,27 +4,33 @@
   fetchFromGitHub,
   gitUpdater,
   nixosTests,
+  boost,
   cmake,
   glib,
+  glm,
   gtest,
   libevdev,
+  libglvnd,
   libnotify,
+  libuuid,
   libxkbcommon,
+  mesa,
   mir,
   nlohmann_json,
+  pcre2,
   pkg-config,
   yaml-cpp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "miracle-wm";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "mattkae";
     repo = "miracle-wm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-bpKv0E3nfnJkeYsVgJ/d3f8bCZ1mBn9Faj5YUXsPCAk=";
+    hash = "sha256-Ss93yI33e+XFjbKedbBjmYHkjPeWUWxEStwNTgTszA4=";
   };
 
   postPatch =
@@ -48,12 +54,18 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    boost
     glib
+    glm
     libevdev
+    libglvnd
     libnotify
+    libuuid
     libxkbcommon
+    mesa # gbm.h
     mir
     nlohmann_json
+    pcre2
     yaml-cpp
   ];
 
