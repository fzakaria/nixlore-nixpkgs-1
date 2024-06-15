From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime-music: disable failing test
Date: Sat, 15 Jun 2024 07:22:34 +0000
Message-ID: <320000.patch.d4a959341265@nixpkgs.nixlore.dev>
In-Reply-To: <320000@nixpkgs.nixlore.dev>
References: <320000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320000/commits/d4a959341265806c36e86752a6618c138811272e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/sublime-music/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/sublime-music/package.nix b/pkgs/by-name/su/sublime-music/package.nix
index e2a7874a0eb0..d67e620052ea 100644
--- a/pkgs/by-name/su/sublime-music/package.nix
+++ b/pkgs/by-name/su/sublime-music/package.nix
@@ -57,7 +57,7 @@ python3.pkgs.buildPythonApplication rec {
   ++ lib.optional networkSupport networkmanager
   ;
 
-  propagatedBuildInputs = with python3.pkgs; [
+  dependencies = with python3.pkgs; [
     bleach
     bottle
     dataclasses-json
@@ -82,6 +82,8 @@ python3.pkgs.buildPythonApplication rec {
   disabledTests = [
     # https://github.com/sublime-music/sublime-music/issues/439
     "test_get_music_directory"
+    # Test want to play with mpv
+    "test_play"
   ];
 
   pythonImportsCheck = [
