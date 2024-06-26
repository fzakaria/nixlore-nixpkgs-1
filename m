From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lgogdownloader: 3.12 -> 3.14
Date: Wed, 26 Jun 2024 16:50:18 +0000
Message-ID: <322684.patch.e52335e6f463@nixpkgs.nixlore.dev>
In-Reply-To: <322684@nixpkgs.nixlore.dev>
References: <322684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322684/commits/e52335e6f463cc723cad440d0c6f455e044ec582
X-GitHub-Login: LudovicoPiero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
---
 pkgs/games/lgogdownloader/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/lgogdownloader/default.nix b/pkgs/games/lgogdownloader/default.nix
index a03a05bcb356..c0eaa3cd93f6 100644
--- a/pkgs/games/lgogdownloader/default.nix
+++ b/pkgs/games/lgogdownloader/default.nix
@@ -11,6 +11,7 @@
 , rhash
 , tinyxml-2
 , help2man
+, html-tidy
 , wrapQtAppsHook
 , qtbase
 , qtwebengine
@@ -22,19 +23,20 @@
 
 stdenv.mkDerivation rec {
   pname = "lgogdownloader";
-  version = "3.12";
+  version = "3.14";
 
   src = fetchFromGitHub {
     owner = "Sude-";
     repo = "lgogdownloader";
-    rev = "v${version}";
-    hash = "sha256-IjZizO0HWDqtviY3TZ3AYYm5A0sU74YXjfFEtvQvv04=";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-pxYiSefscglHN53wvp38Ec4/3X46sWc56Y4YKNtqABQ=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
     help2man
+    html-tidy
   ] ++ lib.optional enableGui wrapQtAppsHook;
 
   buildInputs = [
