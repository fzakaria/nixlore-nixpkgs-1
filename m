From: "Ludovico Piero" <lewdovico@gnuweeb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] lgogdownloader: 3.12 -> 3.14
Date: Fri, 04 Oct 2024 13:50:06 +0000
Message-ID: <346433.patch.39b5f2cd31f3@nixpkgs.nixlore.dev>
In-Reply-To: <346433@nixpkgs.nixlore.dev>
References: <346433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346433/commits/39b5f2cd31f303af429a80c146a319f05b982615
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ludovico Piero <lewdovico@gnuweeb.org>
(cherry picked from commit e52335e6f463cc723cad440d0c6f455e044ec582)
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
