From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] qxmpp: update upstream
Date: Fri, 06 Jun 2025 07:41:40 +0000
Message-ID: <414449.patch.a72edd6dc1b8@nixpkgs.nixlore.dev>
In-Reply-To: <414449@nixpkgs.nixlore.dev>
References: <414449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414449/commits/a72edd6dc1b86cd2d240ac9e31bdfa524c020bf7
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qx/qxmpp/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/qx/qxmpp/package.nix b/pkgs/by-name/qx/qxmpp/package.nix
index d8cf5f1f85e1..c1b83ef71a50 100644
--- a/pkgs/by-name/qx/qxmpp/package.nix
+++ b/pkgs/by-name/qx/qxmpp/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitHub,
+  fetchFromGitLab,
   cmake,
   pkg-config,
   kdePackages,
@@ -15,10 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "qxmpp";
   version = "1.10.2";
 
-  src = fetchFromGitHub {
-    owner = "qxmpp-project";
+  src = fetchFromGitLab {
+    domain = "invent.kde.org";
+    owner = "libraries";
     repo = "qxmpp";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-M3F4tNIO3RvDxk/lce8/J6kmQtnsGLILQ15uEzgyfds=";
   };
 
@@ -59,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Cross-platform C++ XMPP client and server library";
-    homepage = "https://github.com/qxmpp-project/qxmpp";
+    homepage = "https://invent.kde.org/libraries/qxmpp";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ astro ];
     platforms = with lib.platforms; linux;
