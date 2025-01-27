From: "Peter H. Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] WIP
Date: Mon, 27 Jan 2025 20:39:41 +0000
Message-ID: <377400.patch.30d063f6eab0@nixpkgs.nixlore.dev>
In-Reply-To: <377400@nixpkgs.nixlore.dev>
References: <377400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377400/commits/30d063f6eab0b4fb534e7882f3b6de19eec021d9
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gemrb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gemrb/package.nix b/pkgs/by-name/ge/gemrb/package.nix
index 73c3abae4494..72ad54c18c0e 100644
--- a/pkgs/by-name/ge/gemrb/package.nix
+++ b/pkgs/by-name/ge/gemrb/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  runCommandNoCC,
+  runCommand,
   fetchFromGitHub,
   cmake,
   pkg-config,
@@ -37,7 +37,7 @@ let
     hash = "sha256-+aPnOJQGRblqcrblVU5ZwA8CZqeT19rxEtn3GLuofYU=";
   };
 
-  icons = runCommandNoCC "gemrb-icons" { nativeBuildInputs = [ imagemagick ]; } ''
+  icons = runCommand "gemrb-icons" { nativeBuildInputs = [ imagemagick ]; } ''
     for s in 48 64 96 128 256 512 1024; do
       size=''${s}x''${s}
       dir=$out/share/icons/hicolor/$size
