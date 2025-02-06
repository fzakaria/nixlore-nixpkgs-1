From: "RoGreat" <roguegreat@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] goverlay: link libGL
Date: Thu, 06 Feb 2025 08:29:13 +0000
Message-ID: <379786.patch.8a5a751302ea@nixpkgs.nixlore.dev>
In-Reply-To: <379786@nixpkgs.nixlore.dev>
References: <379786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379786/commits/8a5a751302ead877db4258fcbe4181f8bd4ff250
X-GitHub-Login: RoGreat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goverlay/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/goverlay/package.nix b/pkgs/by-name/go/goverlay/package.nix
index db9051fe10b4..fe52673ef1ea 100644
--- a/pkgs/by-name/go/goverlay/package.nix
+++ b/pkgs/by-name/go/goverlay/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     qt6Packages.qtbase
   ];
 
-  NIX_LDFLAGS = "-lGLU -rpath ${lib.makeLibraryPath buildInputs}";
+  NIX_LDFLAGS = "-lGLU -lGL -rpath ${lib.makeLibraryPath buildInputs}";
 
   buildPhase = ''
     runHook preBuild
