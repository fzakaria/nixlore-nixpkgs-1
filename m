From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/40] ajour: replace vendored with system libcurl
Date: Fri, 08 Nov 2024 05:11:10 +0000
Message-ID: <354399.patch.424a4246a24d@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/424a4246a24df49644bf51106db8ae004b020953
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/games/ajour/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/games/ajour/default.nix b/pkgs/tools/games/ajour/default.nix
index 5ed670a77de6..d5bb680f6f1f 100644
--- a/pkgs/tools/games/ajour/default.nix
+++ b/pkgs/tools/games/ajour/default.nix
@@ -11,6 +11,7 @@
 , freetype
 , kdialog
 , zenity
+, curl
 , openssl
 , libglvnd
 , libX11
@@ -62,6 +63,7 @@ in rustPlatform.buildRustPackage rec {
   ];
 
   buildInputs = [
+    curl
     expat
     freetype
     openssl
