From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scummvm: 2.8.1 -> 2.9.0
Date: Tue, 24 Dec 2024 17:23:24 +0000
Message-ID: <367970.patch.e02d06f45cc1@nixpkgs.nixlore.dev>
In-Reply-To: <367970@nixpkgs.nixlore.dev>
References: <367970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367970/commits/e02d06f45cc11105ddb6beb0f788ad368f31a3ee
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/scummvm/default.nix | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/games/scummvm/default.nix b/pkgs/games/scummvm/default.nix
index 19e4dfe74bb0..716a4787dbfc 100644
--- a/pkgs/games/scummvm/default.nix
+++ b/pkgs/games/scummvm/default.nix
@@ -25,27 +25,20 @@
   CoreMIDI,
   AudioUnit,
   cctools,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
   pname = "scummvm";
-  version = "2.8.1";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "scummvm";
     repo = "scummvm";
     rev = "v${version}";
-    hash = "sha256-8/q16MwHhbbmUxiwJOHkjNxrnBB4grMa7qw/n3KLvRc=";
+    hash = "sha256-4/h1bzauYWNvG7skn6afF79t0KEdgYLZoeqeqRudH7I=";
   };
 
-  patches = [
-    # Fix building with Freetype 2.13.3. Remove after next release.
-    (fetchpatch {
-      url = "https://github.com/scummvm/scummvm/commit/65977961b20ba97b1213b5267da0cb1efb49063b.patch?full_index=1";
-      hash = "sha256-e5dJd3gP8OAD3hEJlvOhMemsNErCKTn7avlprApFig0=";
-    })
-  ];
-
   nativeBuildInputs = [ nasm ];
 
   buildInputs =
@@ -98,6 +91,10 @@ stdenv.mkDerivation rec {
 
   NIX_CFLAGS_COMPILE = [ "-fpermissive" ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     description = "Program to run certain classic graphical point-and-click adventure games (such as Monkey Island)";
     mainProgram = "scummvm";
