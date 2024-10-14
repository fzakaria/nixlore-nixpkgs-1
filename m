From: "Tomo" <tomodachi94@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] oscar: use stdenv.mkDerivation
Date: Mon, 14 Oct 2024 17:14:18 +0000
Message-ID: <348577.patch.99a939f44252@nixpkgs.nixlore.dev>
In-Reply-To: <348577@nixpkgs.nixlore.dev>
References: <348577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348577/commits/99a939f44252149263531ade3584d3fc700a4396
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/oscar/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/oscar/package.nix b/pkgs/by-name/os/oscar/package.nix
index 1af7233bb20a..cdc9c267327d 100644
--- a/pkgs/by-name/os/oscar/package.nix
+++ b/pkgs/by-name/os/oscar/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitLab,
   libGLU,
 }:
-qt5.mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "oscar";
   version = "1.5.1";
 
@@ -22,7 +22,10 @@ qt5.mkDerivation rec {
     qt5.qtserialport
     libGLU
   ];
-  nativeBuildInputs = [ qt5.qmake ];
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    qt5.qmake
+  ];
   postPatch = ''
     substituteInPlace oscar/oscar.pro --replace "/bin/bash" "${stdenv.shell}"
   '';
