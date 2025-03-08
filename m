From: "normalc" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rofi: add pandoc to generate manpages
Date: Sat, 08 Mar 2025 16:45:35 +0000
Message-ID: <388245.patch.20dc9726861a@nixpkgs.nixlore.dev>
In-Reply-To: <388245@nixpkgs.nixlore.dev>
References: <388245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388245/commits/20dc9726861af661015c5ebea736f12389f652b3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves issue #388233.
---
 pkgs/applications/misc/rofi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
index d0cd80aa7da3..3579a3a0b625 100644
--- a/pkgs/applications/misc/rofi/default.nix
+++ b/pkgs/applications/misc/rofi/default.nix
@@ -23,6 +23,7 @@
   check,
   glib,
   buildPackages,
+  pandoc,
 }:
 
 stdenv.mkDerivation rec {
@@ -54,6 +55,7 @@ stdenv.mkDerivation rec {
     pkg-config
     flex
     bison
+    pandoc
   ];
   buildInputs = [
     libxkbcommon
